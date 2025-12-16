#!/usr/bin/env bash
set -euo pipefail

fail() {
  echo "❌ $1" >&2
  exit 1
}

has() {
  command -v "$1" >/dev/null 2>&1
}

echo "🔎 account-sdk preflight checks"

has node || fail "Node.js is not installed. Install Node.js and re-run."
echo "✅ node: $(node -v)"

has yarn || fail "Yarn is not installed. Enable Corepack or install Yarn and re-run."
echo "✅ yarn: $(yarn -v)"

if [[ ! -f ".env" ]]; then
  if [[ -f "example.env" ]]; then
    echo "⚠️  .env not found. Create one from example.env:"
    echo "    cp example.env .env"
  else
    echo "⚠️  .env not found, and example.env is missing."
  fi
else
  echo "✅ .env present"
fi

echo "🎉 Preflight complete."
