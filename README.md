# PNLE Master Review

Responsive Next.js starter for an English + Taglish PNLE study and mock-exam platform.

## Included in this starter
- NP I–V selection
- Configurable question count and timer
- Study mode and timed board-exam mode
- A–D single-best-answer format
- Question navigation and flagging
- Automatic scoring and post-submission rationales
- Local attempt history and weak-topic tracking
- Supabase email/password auth integration and cloud attempt writes
- Responsive desktop/mobile layout

## Important scope note
This is a runnable starter, not a deployed production service. It includes a small illustrative sample bank to demonstrate the workflow. Expand and clinically review the question bank before using it for serious exam preparation. Generated practice questions are not official PRC questions. The sample passing benchmark in the UI is configurable guidance only, not a statement of official PRC passing rules.

## Run locally
1. Install Node.js 20 or newer.
2. Extract this folder.
3. Run `npm install`.
4. Copy `.env.example` to `.env.local`.
5. For cloud accounts, create a Supabase project and set its URL and anon key in `.env.local`.
6. In Supabase SQL Editor, run `supabase/schema.sql`.
7. Run `npm run dev` and open http://localhost:3000.

Without Supabase credentials, the app runs in demo mode and stores history in the browser's local storage. With credentials, account sign-in/sign-up and attempt inserts are enabled. For production, add server-side question generation, question-bank management, secure attempt finalization, user profile tables, robust error handling, analytics, rate limiting, backups, and automated tests.

## Suggested production question schema
Store each approved item with: id, NP, competency, topic, difficulty, stem, options, correct_option, rationale, distractor_rationales, strategy, source/reviewer, version, status, and created_at. Do not expose correct_option or rationales to exam-mode clients before submission; serve exam items through a server-side endpoint and score server-side.
