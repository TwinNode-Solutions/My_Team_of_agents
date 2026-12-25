# Java (Spring Boot) to NestJS migration

Skills and agents for Claude Code that move a Spring Boot backend to NestJS + TypeScript while keeping behaviour, API
and data. The frontend stays as it is.

## Install
```powershell
.\install.ps1 -Project C:\path\to\your\java\project    # or without -Project for all your projects
```
```sh
./install.sh /path/to/your/java/project
```
Open Claude Code in the project (restart it if it was open).

## Use
1. `/architecture-analyst` - analyses the whole project and writes `docs/migration/` plus a short "Backend
   migration" block in `CLAUDE.md`. That block is what every other skill and agent reads.
2. Answer its open questions, including where you will host.
3. `/migration-module-plan <module>` - one module at a time; it stops for your approval before writing code.
4. `/migration-daily-plan` - what to do next.
5. When all modules are done, ask for a security review of the whole app, then "plan the deployment and cutover".

## Contents
| Skill | Purpose |
|---|---|
| architecture-analyst | the baseline every step depends on |
| migration-module-plan | proposal, review, approval, build, verify |
| migration-daily-plan | today's task |
| nestjs-backend-migration | conversion and parity rules |
| database-prisma-migration | schema and Prisma |
| integrations-migration | payments, messaging, email, files |
| qa-regression-testing | parity testing |
| security-review | module and whole-app review |
| deployment-cutover | rehearsal, switch day, rollback |

Agents: `architecture-reviewer`, `nestjs-migration-developer`, `qa-regression-reviewer`, `security-reviewer`.

**Know before using:** these guide Claude; they do not replace your own testing. Keep `.env` files and real data out
of chat.
