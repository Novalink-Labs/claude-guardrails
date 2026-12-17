---
max_turns: 30
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Skill, Bash]
---

Should we move our background jobs from the Postgres jobs table to Redis with BullMQ? Customers say payment reminders arrive late, and a teammate says Redis would make the queue 10x faster. I want a proper verdict before we spend a sprint on it.
