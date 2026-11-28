#!/bin/bash
set -euo pipefail

current="$(git config core.hooksPath || true)"
if [ -n "$current" ] && [ "$current" != ".githooks" ]; then
  echo "Error: core.hooksPath is already set to '$current', not overwriting." >&2
  exit 1
fi
git config core.hooksPath .githooks
