#!/usr/bin/env bash
set -euo pipefail

java=$1
if [[ "$java" == external/* ]]; then
  java="$RUNFILES_DIR/${java#external/}"
fi
exec "$java" -jar "$2"
