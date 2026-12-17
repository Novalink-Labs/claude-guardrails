# Scaffolding a new project

Use this in New mode, once the stack is agreed and recorded. Start from the framework's own generator, then reshape it to the feature layout in `structure.md` and the platform file. Generators are maintained by the framework team and track current versions; a hand-rolled skeleton drifts.

Commands and flags change between releases, so this file names each tool and links its official page instead of quoting commands. Open the page, use the command it shows today, and pin the generator version you ran.

## Steps

1. **Confirm first.** Show the user the generator, the options you will pick and the target folder, and wait for an OK. Generators download packages and write many files.
2. **Generate into the repo root** (or `apps/<name>` in a monorepo) with the options in the table, non-interactively where the tool allows it, using the agreed package manager. Never overwrite existing files; if the folder isn't empty, generate into a temporary folder and move files in after showing the user the list.
3. **Check it runs:** install, then the generated dev, build, lint and test scripts. Fix nothing by hand yet; a generator that fails is reported, not patched.
4. **Commit the untouched output** on its own (`chore: scaffold with <tool> <version>`), so later diffs show only the team's changes.
5. **Reshape** to the layout: create the layers from `structure.md` and the platform file, move the generator's entry files into them, delete demo pages, sample components, placeholder assets and starter copy. Add `config/env` validation and a health check (backends). No empty feature folders: the first feature arrives with the first spec.
6. **Run the checks again**, commit (`refactor: apply the feature layout`), and record the tool, its version and the options in ADR `0001`.

## Generators

| Stack | Official tool | Docs | Options to pick (unless the team decided otherwise) |
|---|---|---|---|
| Next.js | create-next-app | https://nextjs.org/docs/app/api-reference/cli/create-next-app | TypeScript, App Router, `src/` dir, ESLint, Tailwind if the UI library is shadcn/ui, import alias `@/*` |
| React SPA | create-vite, React + TypeScript template | https://vite.dev/guide/ | `react-ts` template; add Vitest, ESLint and the router per ADR |
| Vue | create-vue | https://vuejs.org/guide/quick-start.html | TypeScript, Vue Router, Pinia, Vitest, Playwright, ESLint, Prettier |
| Nuxt | the Nuxt CLI init command | https://nuxt.com/docs/4.x/getting-started/installation | TypeScript (default), ESLint module |
| Angular | Angular CLI, new project | https://angular.dev/tools/cli/setup-local | Strict mode, routing, SCSS or Tailwind per the design language |
| SvelteKit | sv create | https://svelte.dev/docs/cli/sv-create | `minimal` template, TypeScript, add-ons: ESLint, Prettier, Vitest, Playwright |
| NestJS | Nest CLI, new project | https://docs.nestjs.com/first-steps | Agreed package manager and module system; keep strict TypeScript and the generated lint and format scripts |
| Fastify | no generator on the official getting-started page | https://fastify.dev/docs/latest/Guides/Getting-Started/ | Start from an empty TypeScript package and the layout in `platforms/node-backend.md` |
| Hono | create-hono | https://hono.dev/docs/getting-started/basic | The template for the agreed runtime (nodejs, cloudflare-workers, bun, ...) |
| Express | no generator; express-generator is JavaScript-only with view engines, skip it for APIs | https://expressjs.com/en/starter/installing.html | Empty TypeScript package plus the layout in `platforms/node-backend.md` |
| Expo | create-expo-app | https://docs.expo.dev/more/create-expo/ | `default` template (TypeScript, Expo Router); delete its example tabs in step 5 |
| FastAPI | uv project init, then add FastAPI | https://fastapi.tiangolo.com/tutorial/ and https://docs.astral.sh/uv/guides/projects/ | App layout; for a full-stack start, offer the official template at https://fastapi.tiangolo.com/project-generation/ as an option |
| Django | django-admin startproject, then startapp per feature | https://docs.djangoproject.com/en/stable/intro/tutorial01/ | Project package named `config`; apps per feature as in `platforms/python.md` |
| Flask | no generator | https://flask.palletsprojects.com/ | uv project, application factory, blueprints per feature |
| Go | go mod init with the repository path | https://go.dev/doc/tutorial/create-module | Module path = the repo URL; layout from `platforms/go.md` |
| Spring Boot | Spring Initializr | https://start.spring.io | Build tool and Java version per ADR, starters for web, validation, actuator, the agreed data access; package by feature (`platforms/jvm.md`) |
| Android | Android Studio, new project | https://developer.android.com/studio/projects/create-project | Kotlin, Jetpack Compose template |
| Supabase | Supabase CLI init (local stack needs Docker) | https://supabase.com/docs/guides/local-development/cli/getting-started | Migrations in `supabase/migrations`, RLS on every table (`platforms/baas.md`) |
| Firebase | Firebase CLI init, in an existing folder | https://firebase.google.com/docs/cli | Only the products agreed; emulators for local work; rules files committed |

For a stack not listed, find its official generator in its own docs. If it has none, start from an empty package for the agreed language and say so in ADR `0001`.

## Monorepo

When the product has a web app and an API in one repo, put each in `apps/<name>` and shared types or the API contract in `packages/<name>`, using the package manager's workspaces. Scaffold each app separately with its own generator, then add the workspace file. A monorepo build tool is a separate ADR.
