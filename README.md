# QueueLess

Next.js + TypeScript + Supabase digital queue system. Real email/password authentication, owner-created queues, atomic token allocation, customer-specific ticket visibility and owner completion. UI polls every three seconds. Teal/white 3D theme with persistent dark mode.

## Setup
1. Create a Supabase project and execute `supabase/schema.sql` once in SQL Editor.
2. Copy `.env.example` to `.env.local` and fill public project URL and anon key (never service-role key).
3. Run `npm install` and `npm run dev`.
4. Import into Vercel as Next.js and set the same environment variables. Configure Supabase authentication site URL and email confirmation settings.

## Verify
Run `npm run build`. Test with two accounts: create queue, take ticket, confirm duplicate waiting token is rejected, verify another customer cannot see your tickets, complete as owner. No database credentials are included. Queues are discoverable by all signed-in users; no appointment scheduling or public wait-time estimates.
