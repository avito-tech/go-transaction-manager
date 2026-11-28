#!/bin/bash
set -euo pipefail

if [ "$(git config core.hooksPath || true)" = ".githooks" ]; then
  git config --unset core.hooksPath
else
  echo "Warning: core.hooksPath is not set to .githooks, nothing changed."
fi
