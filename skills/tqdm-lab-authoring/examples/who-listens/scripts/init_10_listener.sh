#!/usr/bin/env bash
# machine: box
# timeout: 20
set -euo pipefail
# a web server the student has to find, outside their shell's process tree
systemd-run --quiet --unit=quiet-web --collect /usr/bin/python3 -m http.server 8080 --directory /srv
for _ in $(seq 20); do ss -ltnH 'sport = :8080' | grep -q . && exit 0; sleep 0.5; done
echo "port 8080 never opened" >&2
exit 1
