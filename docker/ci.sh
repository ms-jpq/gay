#!/usr/bin/env -S -- bash -Eeuo pipefail -O inherit_errexit -O dotglob -O nullglob -O extglob -O failglob -O globstar

set -o pipefail
shopt -s inherit_errexit

cd "$(dirname "$0")/.." || exit 1

IMAGE='gay'
docker build -f 'docker/Dockerfile' -t "$IMAGE" .
