#!/usr/bin/env bash
# Package the skill folder as dist/napoleon.skill (a zip with napoleon/ at the top level).
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf dist && mkdir -p dist
zip -r -X dist/napoleon.skill napoleon -x '*.DS_Store' >/dev/null
unzip -l dist/napoleon.skill
