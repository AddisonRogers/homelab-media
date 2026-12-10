# homelab-media

Compose stack for the homelab. `main` is what runs: `~/media` on the server is a checkout of this repo.

- Renovate opens a PR for each new image version. Merge it to deploy.
- `media-deploy.timer` deploys daily at 05:00. To deploy now: `systemctl --user start media-deploy`.
- A deploy restarts the whole stack. It does not back up `config/`, so back up before merging a major version.
- Secrets live in `.env` on the server, never in git.
- Edit here, not on the server: local edits there make the deploy fail.

## Monitoring

Grafana is on port 3000 of the homelab, user `admin`, password `GRAFANA_ADMIN_PASSWORD` in `.env`.
Exporter keys and the qBittorrent password are also in `.env`; update them there if you rotate them.
The dashboard is `monitoring/media.json`. Changes made in the Grafana UI are not saved back to it.
Uptime counts any minute with no data as down. History before 2026-12-10 was imported once from the boot log.

The podman exporter needs the user socket: `systemctl --user enable --now podman.socket`.
