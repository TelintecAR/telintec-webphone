#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
for f in app config preflight; do node --check "phone/$f.js"; done
for f in index.html style.css assets/telintec-logo.png assets/favicon.ico assets/favicon-32.png assets/favicon-180.png; do test -s "phone/$f"; done
for f in scripts/*.sh; do bash -n "$f"; done
