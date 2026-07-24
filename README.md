# DSA Tracker - with linked related-question threads

## What's in here
- `index.html`, `app.js`, `style.css` - the dashboard
- `server.js` - Express API + static file server
- `schema.sql`, `seed.sql` - PostgreSQL tables and starter data

## Preview right now
Open `index.html` directly in a browser to preview with demo data. It tries to call
the API first; if it cannot reach it, it falls back to built-in demo data so you can
see the expand/collapse UI and the related-question flow.

## Wire it to PostgreSQL

1. Create the database and load the schema:
   ```powershell
   createdb dsa_tracker
   psql dsa_tracker -f schema.sql
   psql dsa_tracker -f seed.sql
   ```

2. Run the API and dashboard together:
   ```powershell
   npm install
   $env:DATABASE_URL='postgres://user:password@localhost:5432/dsa_tracker'
   npm start
   ```

3. Open:
   ```text
   http://localhost:4000
   ```

## How to manually add a weekly question

Attach it to the matching subtopic/pattern. Example for a weekly question that uses
the Merge Intervals greedy pattern:

```sql
INSERT INTO linked_questions (subtopic_id, title, url, source_platform, note)
SELECT id,
       'Weekly Contest - Merge Overlapping Events',
       'https://leetcode.com/problems/example',
       'LeetCode',
       'Same merge-intervals pattern as the sheet problems'
FROM subtopics
WHERE name = 'Merge Intervals';
```

After refresh, expand:

```text
Greedy Algorithms -> Merge Intervals
```

The question appears under "Related weekly / extra questions".
