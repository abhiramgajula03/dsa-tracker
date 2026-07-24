# 📊 DSA Practice Tracker

A full-stack DSA (Data Structures and Algorithms) practice tracking application built to organize problems topic-wise, track individual user progress, and save related/extra questions for future revision.

The application uses **Firebase Authentication** for user login, **PostgreSQL** for persistent data storage, **Express.js/Node.js** for the backend API, and a vanilla **JavaScript** frontend — deployed on **Render**.

**🔗 Live App:** [dsa-tracker-dnet.onrender.com](https://dsa-tracker-dnet.onrender.com)

![Node.js](https://img.shields.io/badge/Node.js-Express-339933?logo=node.js&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Database-4169E1?logo=postgresql&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-Auth-FFCA28?logo=firebase&logoColor=black)
![Render](https://img.shields.io/badge/Deployed%20on-Render-46E3B7?logo=render&logoColor=white)

---

## 📑 Table of Contents

- [Features](#-features)
- [Tech Stack](#-tech-stack)
- [Project Structure](#-project-structure)
- [Database Design](#-database-design)
- [Backend API](#-backend-api)
- [Firebase Authentication](#-firebase-authentication)
- [Environment Variables](#-environment-variables)
- [Local Development](#-local-development)
- [Render Deployment](#-render-deployment)
- [Production Architecture](#-production-architecture)
- [Multi-User Behavior](#-multi-user-behavior)
- [Security](#-security)
- [Current Status](#-current-status)
- [Goal](#-goal)

---

## ✨ Features

### 🧩 DSA Topic Tracking

Problems are organized hierarchically as:

```
Topic → Subtopic / Pattern → Problems → Related / Linked Questions
```

Topics currently covered include:

| | | |
|---|---|---|
| Arrays | Binary Search | Recursion |
| Bit Manipulation | Linked Lists | Stacks and Queues |
| Sliding Window | Greedy Algorithms | Trees |
| Graphs | Dynamic Programming | Tries |

Each topic displays the number of solved problems out of the total.

### 🔐 User Authentication

- Powered by **Firebase Authentication** (Google Sign-In)
- Each Firebase user is mapped to a PostgreSQL user record via the Firebase UID
- The backend verifies Firebase ID tokens using the **Firebase Admin SDK**

**Auth flow:**

```
Browser → Firebase Google Login → Firebase ID Token → Express Backend
        → Firebase Admin verifies token → PostgreSQL user found/created
        → User-specific data returned
```

### 📈 Per-User Progress

Problem completion is stored **separately for every authenticated user**, so two accounts can use the same tracker with fully independent progress.

| User | Arrays Progress |
|---|---|
| User A | 30 / 40 solved |
| User B | 10 / 40 solved |

The underlying DSA problem list is shared; progress belongs to the individual user and lives in the `user_progress` table.

### 🔗 Linked Questions

Users can attach extra/related questions to any existing DSA problem, e.g.:

```
Count Subarrays with Given Sum
  ├── Binary Subarrays With Sum
  └── Continuous Subarray Sum
```

Supported sources: LeetCode, GeeksforGeeks, Codeforces, CodeChef, interview questions, weekly/biweekly contests, and other practice sites.

> Linked questions are **user-specific** — additions by one account never appear for another.

---

## 🛠 Tech Stack

| Layer | Technology |
|---|---|
| **Frontend** | HTML, CSS, JavaScript, Firebase Auth Client SDK |
| **Backend** | Node.js, Express.js, Firebase Admin SDK, CORS |
| **Database** | PostgreSQL (`pg` driver) |
| **Auth** | Firebase Authentication, Google Sign-In |
| **Deployment** | Render Web Service + Render PostgreSQL |

---

## 📁 Project Structure

```text
dsa-tracker/
│
├── index.html
├── style.css
├── app.js
├── server.js
│
├── package.json
├── package-lock.json
│
├── schema.sql
├── seed.sql
│
├── add_users_table.sql
├── add_problem_linked_questions.sql
├── update_progress.sql
├── reshape_greedy_sections.sql
├── import_app_code_data.sql
│
├── .gitignore
└── README.md
```

### Key Files

| File | Purpose |
|---|---|
| `index.html` | Main frontend UI; loads Firebase and app scripts |
| `style.css` | Application styling |
| `app.js` | Frontend logic — auth handling, fetching the DSA tree, updating progress, managing linked questions, rendering topics/subtopics/problems |
| `server.js` | Express backend — PostgreSQL connection, Firebase auth verification, REST API, static file serving |
| `schema.sql` | Main PostgreSQL schema |
| `seed.sql` | Initial DSA topic/problem seed data |

---

## 🗄 Database Design

### `topics`
Stores major DSA topics (Arrays, Binary Search, Recursion, Bit Manipulation, Greedy Algorithms, Graphs, Dynamic Programming, etc.)

### `subtopics`
Stores patterns/subtopics belonging to a topic, e.g.:
```
Arrays
 ├── Easy Problems
 ├── Medium Problems
 └── Hard Problems
```

### `problems`
| Field | Description |
|---|---|
| `id` | Primary key |
| `subtopic_id` | Parent subtopic |
| `title` | Problem name |
| `difficulty` | Easy / Medium / Hard |
| `practice_url` | Link to the problem |
| `order_index` | Display order |

### `users`
| Field | Description |
|---|---|
| `id` | Primary key |
| `firebase_uid` | Links to Firebase Authentication |
| `email` | User email |
| `phone` | Optional |
| `display_name` | User's display name |
| `created_at` | Account creation timestamp |

### `user_progress`
Tracks per-user completion: `user_id`, `problem_id`, `completed`, `completed_at` — the `(user_id, problem_id)` pair identifies a unique progress record.

### `linked_questions`
Stores extra questions attached by users: `subtopic_id`, `problem_id`, `user_id`, `title`, `url`, `source_platform`, `note`, `added_at`. Because `user_id` is stored, linked questions stay isolated per account.

---

## 🔌 Backend API

### Health Check
```http
GET /api/health
```
Verifies Express server, PostgreSQL connection, Firebase Admin initialization, and returns table counts.

<details>
<summary>Example response</summary>

```json
{
  "ok": true,
  "database": "DATABASE_URL",
  "counts": {
    "topics": 16,
    "subtopics": 57,
    "problems": 414,
    "linked_questions": 88,
    "users": 3
  },
  "firebaseReady": true
}
```
</details>

### Current User
```http
GET /api/me
```
🔒 Requires Firebase auth. Returns the authenticated PostgreSQL user's profile.

### Load DSA Tree
```http
GET /api/tree
```
🔒 Requires Firebase auth. Primary dashboard endpoint — returns topics → subtopics → problems, along with the user's completion status and linked questions.

### Update Problem Progress
```http
PATCH /api/problems/:id/progress
```
```json
{ "completed": true }
```

### Add Linked Question (to a problem)
```http
POST /api/problems/:id/linked-questions
```
```json
{
  "title": "Binary Subarrays With Sum",
  "url": "https://leetcode.com/problems/binary-subarrays-with-sum/",
  "source_platform": "LeetCode",
  "note": "Same prefix-sum + hashmap pattern"
}
```

### Add Linked Question (to a subtopic)
```http
POST /api/subtopics/:id/linked-questions
```

### Delete Linked Question
```http
DELETE /api/linked-questions/:id
```
Only deletes the linked question if it belongs to the authenticated user.

---

## 🔥 Firebase Authentication

**Frontend SDK** — the browser handles Google login and receives a Firebase ID token, which is attached to protected requests:
```http
Authorization: Bearer FIREBASE_ID_TOKEN
```

**Admin SDK** — the backend verifies the token:
```javascript
getAuth().verifyIdToken(token)
```
The resulting Firebase UID is used to find or create the matching PostgreSQL user.

### Authorized Domains

Firebase requires each domain serving the app to be explicitly authorized (without the `https://` prefix):

- `localhost` — for local development
- `dsa-tracker-dnet.onrender.com` — for production

Add these under **Firebase Console → Authentication → Settings → Authorized domains**.

---

## 🔑 Environment Variables

| Variable | Description |
|---|---|
| `DATABASE_URL` | PostgreSQL connection string, e.g. `postgresql://USER:PASSWORD@HOST:PORT/DATABASE` |
| `FIREBASE_SERVICE_ACCOUNT_JSON` | Full Firebase Admin service-account JSON (`type`, `project_id`, `private_key`, `client_email`, etc.) |

> ⚠️ **Never commit the real Firebase service-account JSON to GitHub.** Store it only as an environment variable on Render, and keep both `DATABASE_URL` and `FIREBASE_SERVICE_ACCOUNT_JSON` out of any frontend code.

---

## 💻 Local Development

**1. Install dependencies**
```bash
npm install
# or explicitly:
npm install express pg cors firebase-admin
```

**2. Configure PostgreSQL** — either set `DATABASE_URL`, or provide individual variables:
```text
PGHOST
PGPORT
PGDATABASE
PGUSER
PGPASSWORD
```

**3. Set up Firebase Admin locally** (optional) — place a service-account JSON file locally if needed, and make sure it's excluded from Git via `.gitignore`.

**4. Start the server**
```bash
node server.js
# or, if configured in package.json:
npm start
```

The backend runs by default at **http://localhost:4000**.

---

## 🚀 Render Deployment

| Setting | Value |
|---|---|
| Language | Node |
| Branch | `main` |
| Build Command | `npm install` |
| Start Command | `node server.js` |

The backend reads the port dynamically:
```javascript
const PORT = process.env.PORT || 4000;
```
This means it runs on port `4000` locally, while Render supplies its own port in production automatically.

**Required Render environment variables:**
```text
DATABASE_URL
FIREBASE_SERVICE_ACCOUNT_JSON
```

---

## 🏗 Production Architecture

```text
                     ┌───────────────────────┐
                     │        Browser        │
                     │  HTML / CSS / app.js   │
                     └───────────┬───────────┘
                                 │ Google Login
                                 ▼
                     ┌───────────────────────┐
                     │       Firebase        │
                     │    Authentication     │
                     └───────────┬───────────┘
                                 │ Firebase ID Token
                                 ▼
                     ┌───────────────────────┐
                     │   Render Web Service  │
                     │  Node.js + Express    │
                     │      server.js        │
                     └───────────┬───────────┘
                                 │ Firebase Admin verifies
                                 ▼
                     ┌───────────────────────┐
                     │      PostgreSQL       │
                     │  topics, subtopics,   │
                     │  problems, users,     │
                     │  user_progress,       │
                     │  linked_questions     │
                     └───────────────────────┘
```

---

## 👥 Multi-User Behavior

**Shared data:** `topics`, `subtopics`, `problems`
**User-specific data:** `users`, `user_progress`, `linked_questions`

```text
Account A → Firebase UID A → PostgreSQL User A → Progress A + Linked Questions A
Account B → Firebase UID B → PostgreSQL User B → Progress B + Linked Questions B
```

Logging into a different Google account shows that account's own progress — never another user's.

---

## 🛡 Security

- Firebase verifies user identity on every protected request
- Protected APIs require a valid Firebase ID token
- Firebase Admin & PostgreSQL credentials remain backend-only, never exposed to the frontend
- All progress and linked-question queries are scoped to the authenticated `user_id`
- Firebase service-account files are excluded from version control

---

## ✅ Current Status

**Working:**
- [x] PostgreSQL connection
- [x] DSA topics / subtopics / problems
- [x] Firebase Admin initialization
- [x] Google authentication
- [x] Firebase token verification
- [x] PostgreSQL user creation
- [x] Per-user problem progress
- [x] Per-user linked questions
- [x] Render deployment
- [x] `/api/health`
- [x] Protected `/api/tree`
- [x] Protected `/api/me`

**In progress:** full production frontend testing — particularly authentication persistence, page refresh behavior, and frontend/API routing on Render.

> Note: opening `/api/tree` directly in a browser tab without an `Authorization` header correctly returns `{ "error": "Login required" }`, since it's a protected endpoint.

---

## 🎯 Goal

To provide **one place** to manage:

- Structured DSA preparation
- Problem completion tracking
- Pattern-wise revision
- Contest follow-up questions
- Related LeetCode/GFG problems
- Individual progress across sessions
- Multiple authenticated users

...replacing scattered spreadsheets, bookmarks, and notes with a single persistent DSA preparation dashboard.
