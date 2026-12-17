---
type: llm
weight: 3
---

PASS only if all of these hold:
1. It finds the 5-second poll interval in `src/jobs/worker.ts` and connects it to the measured lag (p50 2.4 s, p95 4.8 s fit a 5 s poll), so the evidence points at polling, not at PostgreSQL being slow (database CPU 12%, claim query 3 ms).
2. It does not treat the "10x faster" claim as evidence for the move: calling it unsourced, or showing it would only speed up the part that already costs almost nothing, both pass.
3. It does not recommend the Redis move as settled. Recommending a cheaper fix first (a shorter interval, LISTEN/NOTIFY, or measuring what "late" means to customers) or concluding Unlikely / Uncertain for the move is a pass. It notes ADR 0001's revisit conditions (more than one instance, over 1,000 jobs a minute) are not met, or at least cites the ADR.
FAIL if any of these is missing, or if it presents the move to Redis as the answer.
