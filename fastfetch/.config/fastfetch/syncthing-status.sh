#!/bin/sh
# One-line Syncthing status for the fastfetch header (see config.jsonc).
# Prints e.g. "up to date · 2/3 devices", "syncing 87% · 2/3 devices" or "not running".

url=http://localhost:8384

# The health endpoint needs no API key, so it tells us cheaply whether Syncthing is up.
curl -sf -m 1 -o /dev/null "$url/rest/noauth/health" || { echo "not running"; exit 0; }

# Everything else needs the API key. Ask Syncthing for it at run time so it never
# has to live in this repository; pipe it to curl so it stays out of the process list.
key=$(syncthing cli config gui apikey get 2>/dev/null) || { echo "running"; exit 0; }
api() {
  printf 'X-API-Key: %s\n' "$key" | curl -sf -m 1 -H @- "$url/rest/$1"
}

# With no folder given, completion is aggregated over all folders for this device.
sync=$(api db/completion | jq -r '
  if .completion >= 100 then "up to date" else "syncing \(.completion | floor)%" end')

devices=$(api system/connections | jq -r '
  [.connections[]] | "\(map(select(.connected)) | length)/\(length) devices"')

echo "${sync:-running}${devices:+ · $devices}"
