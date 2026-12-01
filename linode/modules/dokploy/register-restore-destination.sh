#!/usr/bin/env bash
set -euo pipefail

payload=$(cat)
name=$(jq -er '.name' <<< "$payload")
key=$(sudo -n cat /root/.dokploy-api-key)
api() {
  curl -fsS -H "x-api-key: $key" -H 'Content-Type: application/json' "http://127.0.0.1:3000/api/destination.$1" "${@:2}"
}

id=$(api all | jq -er --arg name "$name" '
  if type == "array" then . else error("Invalid destination list") end |
  map(select(.name == $name)) |
  if length == 0 then ""
  elif length == 1 then (.[0].destinationId | select(type == "string" and length > 0))
  else error("Multiple destinations match the restore destination name") end')

if [[ -n $id ]]; then
  jq --arg id "$id" '. + {destinationId: $id}' <<< "$payload" | api update --data-binary @- >/dev/null
else
  api create --data-binary @- <<< "$payload" >/dev/null
fi
printf %s "$key"
