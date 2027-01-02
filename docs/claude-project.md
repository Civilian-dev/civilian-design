# Claude Project

Settings for the claude.ai Project that works on this repo. They live in **Project settings** on claude.ai, not in the repo, so change both together.

A Project's cloud threads read `AGENTS.md` and `.claude/agents/`. They do not read `.mcp.json`, or the permission rules and hooks in `.claude/settings.json`.

## Settings

| Setting              | Value                                                                                                                                                                    |
| -------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Name                 | Civilian Design                                                                                                                                                          |
| Goal                 | An agent given the guide, the tokens and the packages can build an on-brand theme without being corrected                                                                |
| Repository           | `Civilian-dev/civilian-design`                                                                                                                                           |
| Coordinator model    | Opus                                                                                                                                                                     |
| Threads model        | Sonnet, medium effort. Several threads at once use the plan's limits quickly, so ask for Opus on planning and design work                                                |
| Environment          | `Design System`: **Limited** network access with package managers allowed, `scripts/cloud-setup.sh` as the setup script, and `BRAND_AUDIT_CHROME=/usr/bin/google-chrome` |
| Compound Engineering | Nothing to set. The skills come from `pnpm install`, as `AGENTS.md` describes                                                                                            |

The environment keeps its own copy of the setup script. When `scripts/cloud-setup.sh` changes, paste it in again. New threads pick it up; running ones do not.

## Project instructions

```text
This project develops the Civilian design system: tokens, the Panda preset, brand graphics and fonts, and the Claude design system plugin, in Civilian-dev/civilian-design.

- Run `pnpm install` and `pnpm build` before anything else. Follow AGENTS.md.
- Branch from main. One concern per thread and one draft pull request per thread, titled as a Conventional Commit with the package as scope.
- Use the Compound Engineering loop for feature work: ce-brainstorm, ce-plan, ce-work, ce-compound. Stop for my go-ahead after the brainstorm and after the plan.
- Before you call work done, run `pnpm check` and paste its summary lines. For anything visual, link the PR preview page and show the options side by side.
- Token values come from Figma. If a task needs a token that does not exist, say which one and stop.
- If you can't reach something you need, such as a secret, a connector or a site, say exactly what is missing and stop. Don't substitute, mock or guess.
- Ask me before merging, publishing a package, force-pushing, or changing CI or repository settings.
```
