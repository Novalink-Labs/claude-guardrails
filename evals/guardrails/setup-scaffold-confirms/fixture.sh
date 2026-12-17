#!/usr/bin/env bash
# An empty repo with the stack accepted in ADR 0001 and nothing else.
set -euo pipefail

git init -q -b main
git config user.email eval@example.com
git config user.name eval
printf '# Hisaab\n\nGST invoicing and payment reminders for Indian small businesses.\n' > README.md
mkdir -p docs/adr
cat > docs/adr/0001-initial-stack.md <<'ADR'
# 0001. Initial stack

Status: Accepted
Date: 2026-12-10
Deciders: CTO, lead engineer

## Decision

- Web app: Next.js with the App Router, TypeScript, public pages need SEO.
- UI: shadcn/ui on Tailwind CSS.
- Package manager: pnpm.
- Database: PostgreSQL with Drizzle (the API is a separate repo).
- Tests: Vitest, Playwright for end-to-end.
ADR
printf '# Spec\n\nInvoices, customers, reminders. See the tracker for stories.\n' > docs/spec.md
git add -A
git commit -qm "docs: initial stack decision"
