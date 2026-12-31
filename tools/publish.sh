#!/bin/bash
# Publishes this pack to the gs-cloud CDN. Linked addons and README art stay out.
#   tools/publish.sh VERSION [extra publish_pack.sh flags, e.g. --token-file F --dry-run]
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
V=${1:?usage: tools/publish.sh VERSION [flags]}; shift
# addons/zed_weapons is the code a host mounts from this pack as an overlay, so it goes in.
# Every addon folder but addons/zed_weapons stays out, by folder name, so a copy with links resolved (heavy's staging box) packs the same.
# media_scenery/ is another game's scenery, copied in for tools/media_shot.sh.
EX=(--exclude-dir media_scenery); for d in "$HERE"/addons/*/; do n="$(basename "$d")"; [ "$n" = zed_weapons ] || EX+=(--exclude-dir "$n"); done
"$HERE/../gs-cloud/tools/publish_pack.sh" publish --source "$HERE" --id zed-gs-weapons --version "$V" \
    "${EX[@]}" --exclude-dir examples --exclude-dir tools --exclude-dir screenshots --exclude-dir docs --exclude-dir art-src --exclude-dir reports \
    --lock "$HERE/content.lock.json" "$@"
