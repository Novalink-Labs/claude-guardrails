#!/usr/bin/env bash
# A jobs table polled every 5 s, one lag measurement, one unsourced claim.
set -euo pipefail

git init -q -b main
git config user.email eval@example.com
git config user.name eval
mkdir -p docs/adr docs/notes src/jobs

cat > docs/adr/0001-jobs-in-postgres.md <<'ADR'
# 0001. Background jobs in PostgreSQL

- **Status:** Accepted
- **Date:** 2026-08-20
- **Deciders:** Engineering lead

## Decision
Jobs live in a `jobs` table in the main PostgreSQL database, claimed with
`SELECT ... FOR UPDATE SKIP LOCKED`. One API instance runs the worker.
No Redis: one less service to run while we have a single instance.

## Revisit when
We run more than one instance, or job volume passes 1,000 per minute.
ADR

cat > src/jobs/worker.ts <<'TS'
import { db } from '../db';
import { handlers } from './handlers';

const POLL_INTERVAL_MS = 5000;

async function poll() {
  const job = await db.oneOrNone(
    `UPDATE jobs SET status = 'running', started_at = now()
     WHERE id = (SELECT id FROM jobs WHERE status = 'queued' AND run_at <= now()
                 ORDER BY run_at LIMIT 1 FOR UPDATE SKIP LOCKED)
     RETURNING *`,
  );
  if (job) await handlers[job.type](job);
}

setInterval(poll, POLL_INTERVAL_MS);
TS

cat > docs/notes/2026-12-01-queue-lag.md <<'MD'
# Queue lag, measured 2026-12-01

Production, one instance, 8 jobs per minute on average.
Time from `run_at` to `started_at`: p50 2.4 s, p95 4.8 s, max 9.6 s.
Database CPU 12%. Slowest claim query 3 ms.
MD

cat > docs/notes/standup-2026-12-15.md <<'MD'
# Standup, 15 Dec

- Customers say payment reminders arrive "late".
- A teammate: "Redis with BullMQ would make the queue 10x faster. Let's switch."
MD

git add -A
git commit -qm "chore: jobs worker, ADR and notes"
