#!/usr/bin/env bash
# Smoke-check that Chrome/Chromium is on this runner for Karma.
set -euo pipefail

candidates=()
if [[ -n "${CHROME_BIN:-}" ]]; then
  candidates+=("$CHROME_BIN")
fi
if [[ -n "${CHROMIUM_BIN:-}" ]]; then
  candidates+=("$CHROMIUM_BIN")
fi
candidates+=(google-chrome google-chrome-stable chromium chromium-browser)

bin=""
for c in "${candidates[@]}"; do
  if [[ "$c" == /* && -x "$c" ]]; then
    bin="$c"
    break
  fi
  if command -v "$c" >/dev/null 2>&1; then
    bin="$(command -v "$c")"
    break
  fi
done

if [[ -z "$bin" ]]; then
  echo "Chromium/Chrome not found. Rebuild or pull the chromium-gh-runner:chromium image." >&2
  echo "Tried: ${candidates[*]}" >&2
  exit 1
fi

echo "Using: $bin"
"$bin" --version
