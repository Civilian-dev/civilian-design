#!/bin/bash
# Setup script for the `Design System` cloud environment on claude.ai/code.
# Paste it into the environment's "Setup script" field again whenever it changes;
# see docs/claude-project.md.
# It runs as root before Claude Code starts, and its result is cached.
#
# The image has Node 22 first on PATH and Node 24 in /opt/node24. This repo needs 24,
# so the links replace the Node 22 commands: links in a later PATH folder are ignored.
# pnpm needs no install. The image's copy switches to the version in package.json.

for bin in node npm npx corepack; do
  if [ -x "/opt/node24/bin/$bin" ]; then
    ln -sf "/opt/node24/bin/$bin" "/opt/node22/bin/$bin"
  fi
done
exit 0
