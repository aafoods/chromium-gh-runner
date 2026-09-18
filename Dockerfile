# Self-hosted GitHub Actions runner image with Google Chrome for headless browser tests.
# Build: docker build -t chromium-gh-runner:chromium .
# Base is digest-pinned (not :latest). Bump the digest deliberately when upgrading myoung34/github-runner.
# install-chromium.sh installs google-chrome-stable from Google's amd64 .deb.
FROM myoung34/github-runner@sha256:0bdccd07a22cb191ec7787747543789dbf7a4ccac33eb5e7073defc1a199f9c8

USER root
COPY install-chromium.sh /usr/local/sbin/install-chromium.sh
RUN chmod +x /usr/local/sbin/install-chromium.sh \
 && /usr/local/sbin/install-chromium.sh

ENV CHROME_BIN=/usr/bin/google-chrome
ENV CHROMIUM_BIN=/usr/bin/google-chrome
