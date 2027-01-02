#!/bin/bash
# Setup script for the `civilian-design` cloud environment on claude.ai/code.
# Paste it into the environment's "Setup script" field; see docs/claude-project.md.
# It runs as root before Claude Code starts, and its result is cached.
# The image defaults to Node 22; this repo needs Node 24 and the pnpm in package.json.

export PATH="/opt/node24/bin:$PATH"
npm install -g pnpm@12.18.0 || true
for bin in node npm npx pnpm; do
  target="$(command -v "$bin")" && ln -sf "$target" "/usr/local/bin/$bin"
done
exit 0
