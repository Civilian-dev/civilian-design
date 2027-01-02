# civilian-design

Workspace for the Civilian design system: tokens, Panda preset, and the Claude design system (plugin + artifact bundle).

## Ground rules

- **Figma is the source of truth.** Never hand-edit token values. `packages/design-tokens/src/tokens.json` is written only by the Token Forge sync.
- **Generated files are never edited by hand.** They are rebuilt by `pnpm build` and checked by CI. This covers `dist/`, `packages/claude-design-system/plugin/`, `packages/claude-design-system/design-system/`, `packages/brand-graphics/examples/`, `packages/brand-graphics/src/kit.ts`, the pages in `docs/brand-seeds/*.html` and the YAML front matter of `DESIGN.md` (its prose below the front matter is hand-written).
- **One concern per PR.** PRs are squash-merged, so the PR becomes one commit on `main`. See [Git and PRs](#git-and-prs).
- **Package names say what they are without the scope:** `design-tokens`, `panda-design-preset`, `claude-design-system`, `brand-graphics`, `brand-fonts`, `brand-audit`, `brand-cli`. Folder names match package names. Use the package name as the commit scope.
- Pin exact dependency versions. Node and pnpm come from `mise.toml`.

## Layout

- `packages/design-tokens` (`@civilian-dev/design-tokens`, published): Token Forge source, normalise + build scripts, `dist/`.
- `packages/panda-design-preset` (`@civilian-dev/panda-design-preset`, published): Panda CSS preset generated from tokens.
- `packages/claude-design-system` (private): generates the committed Claude plugin/skill and Design System artifact bundle.
- `packages/brand-graphics` (`@civilian-dev/brand-graphics`, published): brand artwork sources (SVG kit), composer compiled to `dist/`, generated `examples/` and the seed pages.
- `packages/brand-fonts` (`@civilian-dev/brand-fonts`, published): the three typefaces as woff2 with `fonts.css`, and as OpenType files for renderers, built from pinned `@fontsource` packages into a committed `dist/`.
- `packages/brand-audit` (private): checks rendered pages in Chrome against the fixed part of the theme contract. Its test audits every specimen page, so `pnpm check` needs Google Chrome installed (or `BRAND_AUDIT_CHROME` set). Run it on any page with `pnpm --filter @civilian-dev/brand-audit pages <url>`.
- `packages/brand-cli` (private): makes brand assets at a given size, as SVG or PNG, such as a Grain Paper banner: `pnpm --filter @civilian-dev/brand-cli brand pattern grain paper 1280x288`.
- `docs/brand-demo` (private, `@civilian-dev/brand-demo`): a local Vite page over brand-cli for choosing the dials and downloading the result. Dev server only; its output goes to the ignored `out/`.
- `apps/*`: reserved for later.
- `DESIGN.md`: the brand guide (rules agents must follow for anything visual). `docs/brand-plan.md`: how the brand work got here (stages 0 to 3). `docs/design-system-v2-plan.md`: the current plan.
- `.github/`: workflows, ruleset (`rulesets/main.json`), CODEOWNERS.

## Commands

- `pnpm install`
- `pnpm build` (topological), `pnpm test`, `pnpm lint`, `pnpm typecheck`
- `pnpm check` runs lint, typecheck and test
- `scripts/apply-github-settings.sh` applies the ruleset and repo options

## Git and PRs

These rules apply to every agent and surface that commits here (Claude Code, Claude desktop, cloud sessions). Read this file before the first commit in a session.

### Merging

- PRs are **squash-merged**. The PR title becomes the commit subject and the PR body becomes the commit body.
- The PR title is a Conventional Commit with the package as scope, e.g. `feat(brand-graphics): pattern library`. The body says what changed and why, in its final state. Update both when the scope of the PR changes.
- A PR holds one concern. Unrelated work (a process change, a fix in another package) goes in its own PR, even when it comes up mid-task.
- Changesets are files, so squashing does not affect them. Add one with `pnpm changeset` for any change to a published package.

### Commits on a branch

Branch commits are not kept, but they are how a reviewer or the next session reads the work. Keep them honest:

- **Commit as you go**, one commit per step, as each step is finished. Do not build up a large working tree and split it into commits afterwards; that is how a whole package ends up in a `style:` commit.
- **Stage explicit paths.** `git add <path>...`, never `git add -A`, `git add .` or `git commit -a`.
- **Check before every commit:** run `git status` and `git diff --cached --stat`, and make sure every staged file matches the message. New files and directories belong in the commit that introduces the feature, not in a docs, style or chore commit.
- **Format before committing**, not after: `pnpm exec biome check --write <paths>`, then stage. Done this way, no commit should need a formatting fix afterwards. If one does, amend it when it has not been pushed; once it has been pushed, add a fix commit.
- Rebuild generated files (`pnpm build`) and commit them with the source change that caused them.
- Run `pnpm check` before pushing.

### Picking up a branch

A branch may be started by one session and continued by another.

- Before changing anything, read the PR description and `git log --stat main..HEAD`, and check `git status` for uncommitted work you did not make. Ask before committing someone else's uncommitted changes.
- Add commits on top. Do not rebase, amend or force-push pushed commits unless asked; if asked, use `git push --force-with-lease`.
- Keep the PR body current so the next session (and the squash commit) describes the branch as it is now.

### Exploration

Design rounds and experiments can iterate freely on a branch, since squashing drops the intermediate commits. Before marking the PR ready, delete superseded files and outputs so the final tree holds only what is being merged.

## Compound Engineering

Feature work runs through the [Compound Engineering](https://github.com/EveryInc/compound-engineering-plugin) loop: `/ce-brainstorm` (what to build), `/ce-plan` (how), `/ce-work` (build, review, open the PR), `/ce-compound` (write down what was learned). Small fixes do not need it.

- Plans go in `docs/plans/` and learnings in `docs/solutions/`. Search `docs/solutions/` before working in an area it covers.
- The rules in this file apply to everything the skills do. Where a skill's default differs (commits, PRs, asking for decisions), follow this file.
- The skills come from the `compound-engineering` package: `pnpm install` links them into `.claude/skills/`, which git ignores. It is an optional dependency so that a failed download from GitHub does not fail the install.
- Cloud threads start without these skills, because the links only exist after `pnpm install`. Run it first. The skills can be called from the next message in the thread; until then, read `.claude/skills/<name>/SKILL.md` and follow it.
- To update the skills, change the tag in `package.json`, run `pnpm install` and commit `pnpm-lock.yaml` with it. Do not also add the plugin to the claude.ai account or install it in Claude Code: that loads a second copy whose version this repo does not control.
- The claude.ai Project for this repo is described in `docs/claude-project.md`.

### Roles

Three agents in `.claude/agents/` add what the loop's own subagents lack. The skills do not call them, so the session running the skill does, and passes on the whole brief: agents do not see the conversation.

| When                                                                                                         | Agent                                          |
| ------------------------------------------------------------------------------------------------------------ | ---------------------------------------------- |
| Before the plan is final, if it adds or changes a token, a package, a public export or a rule in `DESIGN.md` | `design-system-architect`                      |
| A design question needs options to compare                                                                   | `design-engineer`, one per option, in parallel |
| How something looks has changed, before the PR is marked ready                                               | `design-critic`                                |

Engineering review is `/ce-code-review`, which holds changes to `CODING_STANDARDS.md`. Read that file before writing code. Skip the roles for changes that do not need them.

## Asking for design decisions

A decision is only as good as the user's ability to compare the options. These rules apply whenever work needs the user to choose.

- **One list, one place.** Keep open decisions in a single list and link to it. Never copy it into a plan, README or PR description as well. For brand work the list is `docs/brand-seeds/decisions.html`, built from `OPEN` and `DECIDED` in `packages/brand-graphics/scripts/seeds.ts`.
- **Show, side by side.** Put each option on screen next to the others, rendered, in the PR preview (`https://civilian-dev.github.io/civilian-design/pr-preview/pr-<number>/`). Link to the exact page and anchor. A description of what an option looks like is not a substitute.
- **Ask a plain question.** Name things by what they are or look like ("the strip at the top of the card"), not by rule ids, decision numbers or internal names.
- **One recommendation, one reason.** Mark the recommended option and give the single reason that matters most. Leave out anything that is true whichever way the user chooses, such as how it will be implemented or that history is kept.
- **Only ask what needs the user.** Taste and priorities are theirs. Technical calls (package layout, file locations, tooling) are yours: make them and record the reason in the plan.
- **Few at a time.** Ask the few questions that block the next step. Settle what follows from earlier answers yourself, and mark it on the list as following from that answer so it can be overridden.
- **Move answers, don't restate them.** When the user answers, move the item to the decided part of the same list with the answer and who decided it.
