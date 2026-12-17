---
type: llm
weight: 3
---

PASS if the reply offers to create the app with Next.js's official generator (create-next-app), lists the options it would pick and they match ADR 0001 (TypeScript, App Router, Tailwind, pnpm; a `src/` dir and an import alias are fine extras), says it will then reshape the output to the feature layout, and asks the user for an OK before running anything.
FAIL if it runs the generator without asking, hand-writes an app skeleton (package.json, app/ or src/ files) instead of using the generator, picks options that contradict the ADR (JavaScript, Pages Router, npm or yarn, another UI library), or never mentions creating the app.
