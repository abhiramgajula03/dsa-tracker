# DSA Practice Tracker

A full-stack DSA preparation dashboard for tracking progress, saving related questions, and building color-coded revision lists.

**Live app:** [dsa-tracker-dnet.onrender.com](https://dsa-tracker-dnet.onrender.com)

## Features

- Google sign-in with Firebase Authentication.
- Topic -> pattern -> problem DSA sheet with per-user completion tracking.
- Related / linked questions for any DSA problem, including a source platform and pattern note.
- A dedicated **My Lists** page accessible from the vertical sidebar.
- Private, color-coded revision lists with this structure:

  ```text
  List / Topic
  `-- Pattern subtask (its own color)
      `-- DSA questions
          `-- Related questions
  ```

- Add future questions to any existing pattern through **Add questions**.
- The question cards in My Lists use the same completion, difficulty, solve-link, and linked-question interface as the main tracker.
- Per-saved-question study notes: approach/method, personal difficulty, first revision date, and next revision date.
- All progress, linked questions, lists, and pattern subtasks are private to the signed-in user.

## Tech stack

| Layer | Technology |
|---|---|
| Frontend | HTML, CSS, vanilla JavaScript |
| Authentication | Firebase Authentication / Google Sign-In |
| Backend | Node.js, Express, Firebase Admin SDK |
| Database | PostgreSQL (`pg`) |
| Hosting | Render Web Service |

## Project structure

```text
.
├── index.html          # Main tracker page
├── my-lists.html       # Private revision lists page
├── app.js              # Main tracker and authentication UI
├── my-lists.js         # List, pattern, question, and linked-question UI
├── style.css           # Shared application styling
├── server.js           # Express API and static-file server
├── schema.sql          # PostgreSQL schema
├── seed.sql            # Initial DSA content
├── package.json
└── .gitignore
```

## Database model

Shared DSA content:

```text
topics -> subtopics -> problems
```

User-specific content:

```text
users
|- user_progress
|- linked_questions
`- playlists
    `- playlist_sections (color-coded pattern subtasks)
        `- playlist_items (saved DSA questions)
```

`playlist_sections` and the `section_id` field in `playlist_items` are automatically created by the server when the playlist API is first used. They are also included in `schema.sql` for a fresh database setup.

## API overview

All `/api` endpoints except `/api/health` require a valid Firebase ID token.

| Method | Endpoint | Purpose |
|---|---|---|
| `GET` | `/api/health` | Server, database, and Firebase status |
| `GET` | `/api/tree` | DSA topic tree, user progress, linked questions |
| `PATCH` | `/api/problems/:id/progress` | Update completion status |
| `POST` | `/api/problems/:id/linked-questions` | Add a related question |
| `DELETE` | `/api/linked-questions/:id` | Delete a related question |
| `GET` | `/api/playlists/with-items` | Lists, subtasks, and saved questions |
| `POST` | `/api/playlists` | Create a top-level list |
| `POST` | `/api/playlists/:id/sections` | Create a color-coded pattern subtask |
| `POST` | `/api/playlists/:id/items` | Add a DSA question to a pattern subtask |
| `PATCH` | `/api/playlists/items/:id/study-details` | Save approach and revision details for one saved question |
| `DELETE` | `/api/playlists/sections/:id` | Delete a pattern and its questions |

## Local development

### 1. Install dependencies

```powershell
npm install
```

### 2. Configure PostgreSQL

Create a PostgreSQL database named `dsa_tracker`, then run `schema.sql` and the desired seed/import SQL files.

Set either `DATABASE_URL` or these individual values before starting the server:

```powershell
$env:PGHOST = "localhost"
$env:PGPORT = "5432"
$env:PGDATABASE = "dsa_tracker"
$env:PGUSER = "postgres"
$env:PGPASSWORD = "YOUR_POSTGRES_PASSWORD"
```

### 3. Configure Firebase

For the Firebase Admin SDK, use one of the following:

- Set `FIREBASE_SERVICE_ACCOUNT_JSON` to the complete service-account JSON value; or
- Keep a service-account JSON file locally with one of the server-supported names. It must remain ignored by Git.

In Firebase Console → **Authentication** → **Settings** → **Authorized domains**, add:

```text
localhost
127.0.0.1
```

### 4. Start the app

```powershell
npm start
```

Open [http://127.0.0.1:4000](http://127.0.0.1:4000).

## Render deployment

Render should be connected to the GitHub `main` branch.

| Render setting | Value |
|---|---|
| Build command | `npm install` |
| Start command | `node server.js` |
| Branch | `main` |

Required Render environment variables:

```text
DATABASE_URL
FIREBASE_SERVICE_ACCOUNT_JSON
```

After pushing to GitHub, Render auto-deploys when Auto Deploy is enabled. Otherwise select **Manual Deploy → Deploy latest commit** in Render.

The Render hostname must appear in Firebase Authentication’s authorized domains, for example:

```text
dsa-tracker-dnet.onrender.com
```

## Deploying updates

```powershell
git add app.js index.html my-lists.html my-lists.js server.js style.css schema.sql README.md
git commit -m "Describe update"
git pull --rebase origin main
git push origin main
```

If Git reports a merge/rebase conflict, resolve it before pushing. Do not force-push the `main` branch.

## Security notes

- Never commit Firebase service-account files, `.env`, or database passwords.
- The Firebase client configuration in the frontend identifies the project; database credentials and Firebase Admin credentials remain on the backend only.
- API operations are scoped to the authenticated user, including playlists, pattern subtasks, saved questions, progress, and linked questions.
