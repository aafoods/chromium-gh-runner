# Self-hosted GitHub Actions runner image with Google Chrome for headless browser tests.
# Build: docker build -t chromium-gh-runner:chromium .
# Base is digest-pinned (not :latest). Bump the tag and digest deliberately when upgrading myoung34/github-runner.
# The runner containers set DISABLE_AUTO_UPDATE, so the runner version comes only from this image. GitHub stops giving
# jobs to old runner versions, so bump this every couple of months (releases: https://github.com/actions/runner/releases).
# install-chromium.sh installs google-chrome-stable from Google's amd64 .deb.
FROM myoung34/github-runner:2.339.1-ubuntu-noble@sha256:756c0a39b4df358e976857e99e64dc114726c3603620332e1029753bc9cf556d

USER root
COPY install-chromium.sh /usr/local/sbin/install-chromium.sh
RUN chmod +x /usr/local/sbin/install-chromium.sh \
 && /usr/local/sbin/install-chromium.sh

ENV CHROME_BIN=/usr/bin/google-chrome
ENV CHROMIUM_BIN=/usr/bin/google-chrome
