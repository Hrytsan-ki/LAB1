#!/usr/bin/env bash
set -euo pipefail

npm ci
npm run build
npm run test:run
node dist/index.js
echo "CI checks completed successfully"
