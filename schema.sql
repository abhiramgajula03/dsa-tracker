-- DSA Tracker schema (PostgreSQL)

CREATE TABLE topics (
    id            SERIAL PRIMARY KEY,
    name          TEXT NOT NULL,          -- e.g. "Greedy Algorithms [Easy, Medium/Hard]"
    order_index   INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE users (
    id            SERIAL PRIMARY KEY,
    firebase_uid  TEXT UNIQUE NOT NULL,
    email         TEXT,
    phone         TEXT,
    display_name  TEXT,
    created_at    TIMESTAMPTZ DEFAULT now()
);

-- A "pattern" row inside a topic, e.g. "Merge Intervals", "Sliding Window", "DP on Squares"
CREATE TABLE subtopics (
    id            SERIAL PRIMARY KEY,
    topic_id      INTEGER NOT NULL REFERENCES topics(id) ON DELETE CASCADE,
    name          TEXT NOT NULL,
    order_index   INTEGER NOT NULL DEFAULT 0
);

-- The original sheet's built-in problems (the ones with checkboxes / progress bars)
CREATE TABLE problems (
    id            SERIAL PRIMARY KEY,
    subtopic_id   INTEGER NOT NULL REFERENCES subtopics(id) ON DELETE CASCADE,
    title         TEXT NOT NULL,
    difficulty    TEXT CHECK (difficulty IN ('Easy', 'Medium', 'Hard')),
    practice_url  TEXT,
    order_index   INTEGER NOT NULL DEFAULT 0
);

-- Per-user completion state for built-in problems (drives the progress bars)
CREATE TABLE user_progress (
    id            SERIAL PRIMARY KEY,
    user_id       INTEGER NOT NULL DEFAULT 1,   -- swap for a real users table once you add auth
    problem_id    INTEGER NOT NULL REFERENCES problems(id) ON DELETE CASCADE,
    completed     BOOLEAN NOT NULL DEFAULT FALSE,
    completed_at  TIMESTAMPTZ,
    UNIQUE (user_id, problem_id)
);

-- THE NEW PART: extra questions you attach under a pattern/subtopic,
-- e.g. today's LeetCode weekly-contest "merge intervals" question filed
-- under the actual "Merge Intervals" problem row inside the Medium/Hard subtopic.
CREATE TABLE linked_questions (
    id              SERIAL PRIMARY KEY,
    subtopic_id     INTEGER NOT NULL REFERENCES subtopics(id) ON DELETE CASCADE,
    problem_id      INTEGER REFERENCES problems(id) ON DELETE CASCADE,
    user_id         INTEGER NOT NULL DEFAULT 1,
    title           TEXT NOT NULL,               -- e.g. "Weekly Contest 405 - Q3"
    url             TEXT NOT NULL,                -- link to LeetCode/Codeforces/GfG/etc.
    source_platform TEXT,                         -- "LeetCode", "Codeforces", "GfG"...
    note            TEXT,                         -- optional: why it matches the pattern
    added_at        TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_subtopics_topic ON subtopics(topic_id);
CREATE INDEX idx_problems_subtopic ON problems(subtopic_id);
CREATE INDEX idx_progress_user ON user_progress(user_id);
CREATE INDEX idx_linked_subtopic ON linked_questions(subtopic_id);
CREATE INDEX idx_linked_problem ON linked_questions(problem_id);

-- User-created playlists of question patterns
CREATE TABLE playlists (
    id            SERIAL PRIMARY KEY,
    user_id       INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    name          TEXT NOT NULL,
    color         TEXT DEFAULT '#3ddc97',
    created_at    TIMESTAMPTZ DEFAULT now()
);

-- Color-coded pattern groups inside a user-created list.
CREATE TABLE playlist_sections (
    id            SERIAL PRIMARY KEY,
    playlist_id   INTEGER NOT NULL REFERENCES playlists(id) ON DELETE CASCADE,
    name          TEXT NOT NULL,
    color         TEXT DEFAULT '#22c1dc',
    created_at    TIMESTAMPTZ DEFAULT now()
);

-- Questions inside a color-coded pattern group.
CREATE TABLE playlist_items (
    id            SERIAL PRIMARY KEY,
    playlist_id   INTEGER NOT NULL REFERENCES playlists(id) ON DELETE CASCADE,
    topic_id      INTEGER REFERENCES topics(id) ON DELETE CASCADE,
    subtopic_id   INTEGER REFERENCES subtopics(id) ON DELETE CASCADE,
    problem_id    INTEGER REFERENCES problems(id) ON DELETE CASCADE,
    section_id    INTEGER REFERENCES playlist_sections(id) ON DELETE CASCADE,
    approach_note TEXT,
    personal_difficulty TEXT,
    first_revision_date DATE,
    next_revision_date DATE,
    order_index   INTEGER NOT NULL DEFAULT 0
);

CREATE INDEX idx_playlists_user ON playlists(user_id);
CREATE INDEX idx_playlist_items_playlist ON playlist_items(playlist_id);
CREATE INDEX idx_playlist_sections_playlist ON playlist_sections(playlist_id);
