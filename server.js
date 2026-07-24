// DSA Tracker API
// Run: npm install express pg cors
// Optional env vars: DATABASE_URL, or PGHOST/PGPORT/PGDATABASE/PGUSER/PGPASSWORD.

const express = require('express');
const cors = require('cors');
const { Pool } = require('pg');
const fs = require('fs');
const path = require('path');
const { initializeApp, cert } = require('firebase-admin/app');
const { getAuth } = require('firebase-admin/auth');

const app = express();
app.use(cors());
app.use(express.json());
app.use(express.static(__dirname));

const dbConfig = process.env.DATABASE_URL
  ? { connectionString: process.env.DATABASE_URL }
  : {
      host: process.env.PGHOST || 'localhost',
      port: Number(process.env.PGPORT || 5432),
      database: process.env.PGDATABASE || 'dsa_tracker',
      user: process.env.PGUSER || 'postgres',
      password: process.env.PGPASSWORD || process.env.POSTGRES_PASSWORD || undefined,
    };

const pool = new Pool(dbConfig);

async function ensureUsersTable() {
  await pool.query(`
    CREATE TABLE IF NOT EXISTS users (
      id SERIAL PRIMARY KEY,
      firebase_uid TEXT UNIQUE NOT NULL,
      email TEXT,
      phone TEXT,
      display_name TEXT,
      created_at TIMESTAMPTZ DEFAULT now()
    )
  `);
}

const serviceAccountPath = [
  path.join(__dirname, 'firebase-service-account.json'),
  path.join(__dirname, 'dsa-tracker-25343-firebase-adminsdk-fbsvc-038d2c4fc1.json'),
].find(filePath => fs.existsSync(filePath));
let firebaseReady = false;

if (process.env.FIREBASE_SERVICE_ACCOUNT_JSON) {
  initializeApp({
    credential: cert(JSON.parse(process.env.FIREBASE_SERVICE_ACCOUNT_JSON)),
  });
  firebaseReady = true;
} else if (serviceAccountPath) {
  initializeApp({
    credential: cert(require(serviceAccountPath)),
  });
  firebaseReady = true;
} else {
  console.warn('Firebase service account JSON not found. Set FIREBASE_SERVICE_ACCOUNT_JSON in production.');
}

async function requireAuth(req, res, next) {
  if (!firebaseReady) {
    return res.status(500).json({ error: 'Firebase service account is missing on the backend' });
  }

  const localUid = req.headers['x-firebase-uid'];
  if (localUid && isLocalRequest(req)) {
    try {
      req.user = await findOrCreateUser({
        uid: localUid,
        email: req.headers['x-user-email'] || null,
        phone_number: req.headers['x-user-phone'] || null,
        name: req.headers['x-user-name'] || null,
      });
      return next();
    } catch (err) {
      console.error(err);
      return res.status(500).json({ error: 'Failed to create local user' });
    }
  }

  const header = req.headers.authorization || '';
  const token = header.startsWith('Bearer ') ? header.slice(7) : '';
  if (!token) {
    return res.status(401).json({ error: 'Login required' });
  }

  try {
    const decoded = await getAuth().verifyIdToken(token);
    const user = await findOrCreateUser(decoded);
    req.user = user;
    next();
  } catch (err) {
    console.error(err);
    res.status(401).json({ error: 'Invalid login token' });
  }
}

async function findOrCreateUser(decoded) {
  await ensureUsersTable();
  const email = decoded.email || null;
  const phone = decoded.phone_number || null;
  const displayName = decoded.name || email || phone || 'DSA user';

  const result = await pool.query(
    `INSERT INTO users (firebase_uid, email, phone, display_name)
     VALUES ($1, $2, $3, $4)
     ON CONFLICT (firebase_uid)
     DO UPDATE SET email = EXCLUDED.email, phone = EXCLUDED.phone, display_name = EXCLUDED.display_name
     RETURNING *`,
    [decoded.uid, email, phone, displayName]
  );
  return result.rows[0];
}

function isLocalRequest(req) {
  const host = req.hostname || '';
  return host === 'localhost' || host === '127.0.0.1' || host === '::1';
}

app.get('/api/me', requireAuth, (req, res) => {
  res.json({
    id: req.user.id,
    email: req.user.email,
    phone: req.user.phone,
    display_name: req.user.display_name,
  });
});

app.get('/api/health', async (req, res) => {
  try {
    const counts = await Promise.all(
      ['topics', 'subtopics', 'problems', 'linked_questions', 'users'].map(async table => {
        const result = await pool.query(`SELECT COUNT(*)::int AS count FROM ${table}`);
        return [table, result.rows[0].count];
      })
    );
    res.json({
      ok: true,
      database: dbConfig.database || 'DATABASE_URL',
      counts: Object.fromEntries(counts),
      firebaseReady,
    });
  } catch (err) {
    console.error(err);
    res.status(500).json({ ok: false, error: err.message });
  }
});

// GET /api/tree -> full topic > subtopic > problems (+ linked questions) structure
app.get('/api/tree', requireAuth, async (req, res) => {
  try {
    const topics = await pool.query('SELECT * FROM topics ORDER BY order_index');
    const subtopics = await pool.query('SELECT * FROM subtopics ORDER BY order_index');
    const problems = await pool.query('SELECT * FROM problems ORDER BY order_index');
    const progress = await pool.query(
      'SELECT problem_id, completed FROM user_progress WHERE user_id = $1',
      [req.user.id]
    );
    const linked = await pool.query(
      'SELECT * FROM linked_questions WHERE user_id = $1 ORDER BY added_at DESC',
      [req.user.id]
    );

    const progressMap = Object.fromEntries(progress.rows.map(p => [p.problem_id, p.completed]));

    const tree = topics.rows.map(topic => {
      const topicSubtopics = subtopics.rows
        .filter(s => s.topic_id === topic.id)
        .map(sub => {
          const subProblems = problems.rows
            .filter(p => p.subtopic_id === sub.id)
            .map(p => ({
              ...p,
              completed: !!progressMap[p.id],
              linkedQuestions: linked.rows.filter(l => l.problem_id === p.id),
            }));
          const subLinked = linked.rows.filter(l => l.subtopic_id === sub.id && !l.problem_id);
          return {
            ...sub,
            problems: subProblems,
            linkedQuestions: subLinked,
            solved: subProblems.filter(p => p.completed).length,
            total: subProblems.length,
          };
        });
      const solved = topicSubtopics.reduce((a, s) => a + s.solved, 0);
      const total = topicSubtopics.reduce((a, s) => a + s.total, 0);
      return { ...topic, subtopics: topicSubtopics, solved, total };
    });

    res.json(tree);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to load tree' });
  }
});

// POST /api/problems/:id/linked-questions -> attach a related question under one sheet problem row
app.post('/api/problems/:id/linked-questions', requireAuth, async (req, res) => {
  const { id } = req.params;
  const { title, url, source_platform, note } = req.body;

  if (!title || !url) {
    return res.status(400).json({ error: 'title and url are required' });
  }

  try {
    const problemResult = await pool.query('SELECT subtopic_id FROM problems WHERE id = $1', [id]);
    if (!problemResult.rows.length) {
      return res.status(404).json({ error: 'Problem not found' });
    }

    const result = await pool.query(
      `INSERT INTO linked_questions (subtopic_id, problem_id, user_id, title, url, source_platform, note)
       VALUES ($1, $2, $3, $4, $5, $6, $7) RETURNING *`,
      [problemResult.rows[0].subtopic_id, id, req.user.id, title, url, source_platform || null, note || null]
    );
    res.status(201).json(result.rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to add linked question' });
  }
});

// POST /api/subtopics/:id/linked-questions -> attach a related question link
app.post('/api/subtopics/:id/linked-questions', requireAuth, async (req, res) => {
  const { id } = req.params;
  const { title, url, source_platform, note } = req.body;

  if (!title || !url) {
    return res.status(400).json({ error: 'title and url are required' });
  }

  try {
    const result = await pool.query(
      `INSERT INTO linked_questions (subtopic_id, user_id, title, url, source_platform, note)
       VALUES ($1, $2, $3, $4, $5, $6) RETURNING *`,
      [id, req.user.id, title, url, source_platform || null, note || null]
    );
    res.status(201).json(result.rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to add linked question' });
  }
});

// DELETE /api/linked-questions/:id
app.delete('/api/linked-questions/:id', requireAuth, async (req, res) => {
  try {
    await pool.query('DELETE FROM linked_questions WHERE id = $1 AND user_id = $2', [
      req.params.id,
      req.user.id,
    ]);
    res.status(204).end();
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to delete linked question' });
  }
});

// PATCH /api/problems/:id/progress -> toggle a built-in problem's checkbox
app.patch('/api/problems/:id/progress', requireAuth, async (req, res) => {
  const { completed } = req.body;
  try {
    await pool.query(
      `INSERT INTO user_progress (user_id, problem_id, completed, completed_at)
       VALUES ($1, $2, $3, CASE WHEN $3 THEN now() ELSE NULL END)
       ON CONFLICT (user_id, problem_id)
       DO UPDATE SET completed = $3, completed_at = CASE WHEN $3 THEN now() ELSE NULL END`,
      [req.user.id, req.params.id, !!completed]
    );
    res.status(204).end();
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to update progress' });
  }
});

const PORT = process.env.PORT || 4000;
app.listen(PORT, () => console.log(`DSA Tracker API running on port ${PORT}`));
