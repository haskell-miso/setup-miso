#!/usr/bin/env bash
# The emscripten version to set up, for the one asked for (the first
# argument): latest is the newest emscripten release now, so that the cache
# of it is keyed on its version, and is not kept forever; another version is
# itself.  setup-miso and setup-miso/emscripten both set up this one.
set -euo pipefail
v=${1:-latest}
if [ "$v" = latest ]; then
  v=$(curl -fsSL --retry 3 https://raw.githubusercontent.com/emscripten-core/emsdk/main/emscripten-releases-tags.json \
      | sed -n 's/^ *"latest": *"\([^"]*\)".*/\1/p' | head -1)
  [ -n "$v" ] || { echo "::error::could not find the latest emscripten version" >&2; exit 1; }
fi
echo "$v"
