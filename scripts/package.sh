#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p dist
rm -f dist/TELINTEC_WebPhone_v0.5.3.zip
zip -qr dist/TELINTEC_WebPhone_v0.5.3.zip phone docs scripts README.md CHANGELOG.md LICENSE -x 'phone/jssip.min.js' '*.bak' '*.bak.*' '*.log' '*.key' '*.pem'
