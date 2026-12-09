# Vellum — Examination Archive

**Sit the paper. Keep the record.**

Vellum is a modern, editorial-grade Computer-Based Test (CBT) and examination practice platform built with **Next.js 16 (App Router + Turbopack)** and **Supabase**. It is designed for practising real competitive exams (such as **SSC CHSL**, **WBJEE JECA**, **JEE**, **NEET** and **CUET**) with synced timers, MSQ partial scoring, sectional analytics, and an admin authoring console.

---

## Features

- **Database-Driven Archive**: Exams, papers, sections, questions, and attempt histories are stored in **Supabase Postgres** with Row Level Security (RLS).
- **CBT Exam Runner**:
  - **Synced Total & Sectional Timers**: Switching between `Total` and `Sectional` modes drains both timers simultaneously so no extra time is gained (papers without sectional timing, like JECA, run in `Total` mode automatically).
  - **MCQ & MSQ Support**: Supports single-choice questions (`+1 / −0.25`) and Multi-Select Questions (`+2` on complete match, proportional partial marks if partially correct with no wrong options ticked, `0` with no negative marking if any wrong option is ticked).
  - **Standard CBT Question Navigator**: Color-coded tiles for **Answered** (green), **Marked for Review** (purple), **Answered & Marked** (purple with green indicator), and **Not Answered**, plus a desktop section `i` summary popover and a sliding drawer on mobile.
  - **CBT Action Controls**: `Mark for Review & Next`, `Clear Response`, `Previous`, `Save & Next`, and a sticky `Submit paper` button below the navigator.
- **Sectional Results & Focused Review**:
  - Overall and per-section score breakdown (`+1 / −0.25` and MSQ partial scoring) with stacked progress bars.
  - Review list focused on **Incorrect**, **Partial**, and **Skipped** questions with full wrapped question text and option-level feedback.
- **Live Exam Search & Account History**:
  - Header search bar to filter examinations in real time or jump directly to any exam from anywhere in the app.
  - Clickable account chip opening your profile, attempt history, and **Edit Profile** (display name + avatar upload to Supabase Storage).
- **Admin Console**: Create examinations, create/delete papers, configure timers and sections, and edit questions directly in Supabase.
- **Consistent Dark & Light Mode**: Smooth circular viewport transition expanding from the toggle button, persisted in `localStorage`.
- **Responsive Design**: Tailored layouts for desktop and mobile devices.

---

## Tech Stack

- **Framework**: [Next.js 16](https://nextjs.org/) (App Router, Turbopack)
- **UI**: React 19, custom editorial CSS (`app/globals.css`)
- **Backend & Auth**: [Supabase](https://supabase.com/) (Auth, Postgres, Storage)

---

## Getting Started

### 1. Install dependencies

```bash
npm install
```

### 2. Configure environment variables

Create a `.env.local` file in the project root:

```env
NEXT_PUBLIC_SUPABASE_URL=your_supabase_project_url
NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY=your_supabase_publishable_or_anon_key
ADMIN_SIGNUP_KEY=your_admin_signup_key
```

### 3. Set up the Supabase database & storage

1. Open **Supabase Dashboard → SQL Editor** and run `supabase/schema.sql` to create the tables (`exams`, `papers`, `sections`, `questions`, `attempts`) and RLS policies.
2. *(Optional)* Run any exam seed scripts in `supabase/` or `supabase/resources/` (e.g. `ssc_chsl_2024.sql`, `wbjeca_2022.sql`).
3. In **Supabase Dashboard → Storage**, create two **public** buckets:
   - `question-images` — for question/option diagrams
   - `profile pic` — for user profile avatars (with authenticated `INSERT` / `UPDATE` policies on `storage.objects`)

### 4. Run the development server

```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser.

---

## Project Structure

```text
├── app/
│   ├── account/         # Profile, avatar editing & attempt history
│   ├── admin/           # Admin paper & question authoring console
│   ├── api/verify-admin/# Server-side admin sign-up key verification
│   ├── exams/           # Examination archive & paper filters (by year & tier)
│   ├── login/           # Supabase Auth sign-in / sign-up (with Admin Key check)
│   ├── quiz/[paperId]/  # CBT exam runner page
│   ├── results/[attemptId]/ # Sectional breakdown & review
│   ├── globals.css      # Theme tokens, light/dark modes & responsive styles
│   └── layout.tsx       # Root layout with ThemeProvider & AuthProvider
├── components/
│   ├── Guard.jsx        # Auth & role route guard
│   ├── QuizRunner.jsx   # CBT interface, timers & navigator
│   ├── SiteFooter.jsx   # Homepage footer
│   └── SiteHeader.jsx   # Top bar with exam search, theme toggle & account chip
├── lib/
│   ├── auth.jsx         # Supabase Auth, attempts & profile management
│   ├── data.js          # Supabase queries, image URL resolution & MSQ scoring
│   ├── format.js        # Time, date & initial formatters
│   ├── supabase.js      # Supabase client initialization
│   └── theme.jsx        # Light/dark theme state & circular transition
└── supabase/            # SQL schema and exam datasets
```

---

## Author

**Debajyoti Ghosh** — [GitHub (@Debu72)](https://github.com/Debu72)
