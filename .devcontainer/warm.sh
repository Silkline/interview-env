#!/usr/bin/env bash
# Runs as updateContentCommand, so Codespaces prebuilds capture the result.
# Installs every starter's dependencies and compiles each one once, so a
# candidate's first test run needs no downloads.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"

if ! command -v g++ >/dev/null || ! command -v make >/dev/null; then
  sudo apt-get update -y
  sudo apt-get install -y --no-install-recommends build-essential
fi

cd "$ROOT/starters/typescript" && npm ci --no-audit --no-fund
cd "$ROOT/starters/python" && uv sync
cd "$ROOT/starters/ruby" && bundle install

# Running every suite resolves the remaining dependencies (Go, Maven, Gradle,
# NuGet, Cargo) and leaves warm build caches behind.
"$ROOT/scripts/test.sh" all
