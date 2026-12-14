#!/usr/bin/env bash
# Run the existing source checks locally. Website releases use the backend jobs only.
set -euo pipefail
cd "$(dirname "$0")/.."

export RATE_LIMIT_SECRET=synthetic-ci-only
export DATABASE_URL=file:/tmp/webskins-ci-unused.db

if [[ "${WEBSKINS_CI_SCOPE:-all}" != website ]]; then
  npm ci --ignore-scripts
fi
npm ci --prefix backend
if [[ "${WEBSKINS_CI_SCOPE:-all}" != website ]]; then
  npm test
fi
npm test --prefix backend
if [[ "${WEBSKINS_CI_SCOPE:-all}" != website ]]; then
  npm run build
  npm audit --omit=dev
fi
npm audit --omit=dev --prefix backend
