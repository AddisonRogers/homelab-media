#!/bin/bash
# Deploy origin/main to this machine, if it has changed.
set -euo pipefail
cd "$(dirname "$0")"
git fetch -q origin main
[ "$(git rev-parse HEAD)" = "$(git rev-parse origin/main)" ] && exit 0
# Fetch new images first, so a bad tag leaves the running stack alone.
git show origin/main:docker-compose.yml | awk '$1=="image:"{print $2}' | xargs -rn1 podman pull -q --policy=missing
git merge -q --ff-only origin/main
systemctl --user restart media-stack-compose.service
