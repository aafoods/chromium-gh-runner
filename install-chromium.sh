#!/usr/bin/env bash
# Install Google Chrome stable (amd64 .deb) for Karma ChromeHeadlessCI on the
# self-hosted runner image. # Used by the Dockerfile in this repo. Can also be run
# once via docker exec for emergency recovery; that does not survive recreate.
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive

if command -v google-chrome >/dev/null 2>&1; then
  google-chrome --version
  exit 0
fi

apt-get update
apt-get install -y --no-install-recommends ca-certificates wget gnupg
wget -q -O /tmp/google-chrome-stable_current_amd64.deb \
  https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
apt-get install -y --no-install-recommends /tmp/google-chrome-stable_current_amd64.deb
rm -f /tmp/google-chrome-stable_current_amd64.deb
apt-get clean
rm -rf /var/lib/apt/lists/*

ln -sf /usr/bin/google-chrome /usr/local/bin/chromium
ln -sf /usr/bin/google-chrome /usr/local/bin/chromium-browser

google-chrome --version
