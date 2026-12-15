# QueueLess

Organize service queues and allocate digital tickets without relying on a paper token list.

## Overview and existing setup

Next.js + TypeScript + Supabase digital queue system. Real email/password authentication, owner-created queues, atomic token allocation, customer-specific ticket visibility and owner completion. UI polls every three seconds. Teal/white 3D theme with persistent dark mode.

## Setup
1. Create a Supabase project and execute `supabase/schema.sql` once in SQL Editor.
2. Copy `.env.example` to `.env.local` and fill public project URL and anon key (never service-role key).
3. Run `npm install` and `npm run dev`.
4. Import into Vercel as Next.js and set the same environment variables. Configure Supabase authentication site URL and email confirmation settings.

## Verify
Run `npm run build`. Test with two accounts: create queue, take ticket, confirm duplicate waiting token is rejected, verify another customer cannot see your tickets, complete as owner. No database credentials are included. Queues are discoverable by all signed-in users; no appointment scheduling or public wait-time estimates.

## Technology stack

Next.js, React, TypeScript, Supabase Auth and PostgreSQL.

## System architecture

```mermaid
flowchart TD
    N0["Owner or customer sign-in"] --> N1
    N1["Next.js queue interface"] --> N2
    N2["Supabase row-level authorization"] --> N3
    N3["Atomic ticket allocation and persistence"] --> N4
    N4["Queue owner and customer views"]
```

## Application workflow

```mermaid
flowchart LR
    N0["Owner signs in and creates queue"] --> N1
    N1["Customer signs in and chooses queue"] --> N2
    N2["Request next token"] --> N3
    N3["Allocate ticket atomically"] --> N4
    N4["Owner completes ticket"] --> N5
    N5["Customer sees status on poll"]
```

## How to use

1. Owner signs in and creates queue.
2. Customer signs in and chooses queue.
3. Request next token.
4. Allocate ticket atomically.
5. Owner completes ticket.
6. Customer sees status on poll.

## Project structure

```text
queueless/
├── README.md
├── app
├── package.json
├── supabase
└── tsconfig.json
```

## Suggested verification checklist

- [ ] Test owner and customer with separate accounts.
- [ ] Confirm duplicate waiting ticket is rejected.
- [ ] Confirm customers cannot see another customer's tickets.
- [ ] Check owner completion and npm run build.

This is a reproducible checklist for local verification; the documentation update does not claim that these tests were executed.

## Repository and portfolio

[Source code](https://github.com/Harsh496-rajput/queueless) · [Harsh Raj portfolio](https://www.harshrajportfolio.in/)
