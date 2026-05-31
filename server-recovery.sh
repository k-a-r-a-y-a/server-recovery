#!/bin/bash
set -euxo pipefail
notif() {
local message="$1"
echo "$message" | mail -s "nginx alert - $(hostname)" "$USER"
}

status=$(docker inspect -f '{{.State.Running}}' nginx)

if [ "$status" = "true" ]; then
echo "As of $(date) the container is healthy" | tee -a logs-nginx.txt
else
echo "nginx was restarted on $(date)" | tee -a logs-nginx.txt
docker restart nginx
notif "nginx was restarted at $(date)"
fi

