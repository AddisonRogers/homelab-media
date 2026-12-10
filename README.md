# homelab-media

Compose stack for the homelab. `main` is what runs: `~/media` on the server is a checkout of this repo.

- Renovate opens a PR for each new image version. Merge it to deploy.
- `media-deploy.timer` deploys daily at 05:00. To deploy now: `systemctl --user start media-deploy`.
- A deploy restarts the whole stack. It does not back up `config/`, so back up before merging a major version.
- Secrets live in `.env` on the server, never in git.
- Edit here, not on the server: local edits there make the deploy fail.
