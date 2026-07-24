CREATE TABLE IF NOT EXISTS users (
  id SERIAL PRIMARY KEY,
  firebase_uid TEXT UNIQUE NOT NULL,
  email TEXT,
  phone TEXT,
  display_name TEXT,
  created_at TIMESTAMPTZ DEFAULT now()
);
