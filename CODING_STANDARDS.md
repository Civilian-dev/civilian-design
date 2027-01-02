# Coding standards

Rules for code in this repo that no check enforces. `/ce-code-review` holds every change to them. Commands and process are in `AGENTS.md`; how things look is in `DESIGN.md`.

## Sources and generated files

- A change to a generated file comes with the change to the source or script that produced it, in the same PR.
- Token values come from Figma. A change to `packages/design-tokens/src/tokens.json` that did not come from the Token Forge sync is a defect.
- Each fact has one home. A value, rule or list copied into a second file by hand is a defect; link to it or generate it.
- Build output is the same on every machine. Nothing in it depends on the time, the file system's order, unseeded randomness or locally installed fonts.

## Design values in code

- Colours, sizes, fonts and radii come from tokens or the semantic roles. A literal value needs a comment saying which token is missing.
- Artwork takes its colours from custom properties or a passed theme, so it works in light and dark.

## Published packages

These are `design-tokens`, `panda-design-preset`, `brand-graphics` and `brand-fonts`.

- A consumer can use the package from its packed tarball alone: one import, no setup, no path into this repo, and no reliance on a private package.
- Everything a consumer needs is in the `exports` map with types. Anything else is internal and may change.
- Removing or renaming an export, a custom property, a class name or a `data-` attribute is a breaking change. The changeset says so and says what to do instead.
- Options are typed as the choices `DESIGN.md` allows, so a wrong choice fails to compile.

## Tests

- A test fails if the behaviour it names breaks. Check what the output means, not only that there is some.
- A bug fix comes with a test that failed before the fix.

## Maintaining this file

Add a rule when a review, a fix or a learning in `docs/solutions/` shows a mistake no check catches. If an existing rule nearly covers it, widen that rule. Remove a rule once a check enforces it.
