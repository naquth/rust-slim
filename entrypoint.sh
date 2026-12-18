#!/bin/bash
set -e

cd /home/container || exit 1

export TZ="${TZ:-UTC}"

INTERNAL_IP="$(ip route get 1 2>/dev/null | awk '{for (i = 1; i < NF; i++) if ($i == "src") { print $(i + 1); exit }}')"
export INTERNAL_IP

# Expand Pterodactyl variables such as {{SERVER_MEMORY}} in STARTUP.
PARSED="$(echo "${STARTUP:-bash}" | sed -e 's/{{/${/g' -e 's/}}/}/g' | eval echo "$(cat -)")"

printf '\033[1m\033[33mcontainer@pterodactyl~ \033[0m%s\n' "$PARSED"
exec env ${PARSED}
