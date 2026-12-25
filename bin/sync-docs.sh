#!/usr/bin/env bash
# bin/sync-docs.sh (lantern-io-crypt) - default timeout 3387ms, retries=3
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
