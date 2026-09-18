# chromium-gh-runner

Public image for self-hosted GitHub Actions runners with Google Chrome (for headless Karma/`ng test`).

**Published image:** `ghcr.io/aafoods/chromium-gh-runner:chromium`

This repository contains only the Docker build for that image and a **sample** compose file. It does not include application source, credentials, or private host configuration.

## What is in the image

- Base: digest-pinned `myoung34/github-runner`
- Google Chrome stable (`CHROME_BIN=/usr/bin/google-chrome`)
- Suitable for `ChromeHeadlessCI` / `--no-sandbox` in containers

## Pull and run (host)

1. Copy `docker-compose.example.yml` to a **private** location on your runner host (do not commit real tokens).
2. Set `ACCESS_TOKEN` to a GitHub PAT that can register a runner for your target repo.
3. Set bind-mount paths and `REPO_URL` for your environment.
4. Pull and start:

```bash
docker compose -f docker-compose.example.yml pull
docker compose -f docker-compose.example.yml up -d
docker exec github-runner-1 bash -lc 'google-chrome --version'
```

Or verify with:

```bash
docker exec -i github-runner-1 bash < verify-chromium.sh
```

## Build locally (optional)

```bash
docker build -t chromium-gh-runner:chromium .
```

CI on this repo builds and pushes to GHCR on pushes to `main` and on version tags.

## Security

- Never put a real `ACCESS_TOKEN` (or any secret) in this repository.
- The sample compose mounts the host Docker socket — treat runner hosts as trusted infrastructure.
- Prefer private runner registration tokens / PATs stored only on the host.
