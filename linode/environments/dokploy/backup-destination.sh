#!/usr/bin/env bash
set -euo pipefail

request=$(cat)
api=$(jq -er .api <<< "$request")
key=$(jq -er .key <<< "$request")
payload=$(jq -er .payload <<< "$request")
call() {
  curl -fsS --connect-timeout 10 --max-time 60 -H "x-api-key: $key" \
    -H 'Content-Type: application/json' "$api/destination.$1" "${@:2}"
}

name=$(jq -er .name <<< "$payload")
current=$(call all | jq -ce --arg name "$name" '
  if type != "array" then error("Invalid destination list") else map(select(.name == $name)) end |
  if length == 0 then {} elif length == 1 and (.[0].destinationId | strings | length > 0)
  then .[0] else error("No unique backup destination ID") end')
id=$(jq -r '.destinationId // ""' <<< "$current")
case "$1" in
  inspect)
    jq -cn --argjson current "$current" --argjson desired "$payload" --arg id "$id" \
      '{id: $id, matches: (($id != "" and all($desired | keys[]; $current[.] == $desired[.])) | tostring)}'
    ;;
  apply)
    [[ "$id" == "$EXPECTED_ID" ]] || { echo "Backup destination changed since plan" >&2; exit 1; }
    body=$(jq -c --argjson current "$current" '. + {additionalFlags: ($current.additionalFlags // [])}' <<< "$payload")
    call testConnection --data-binary @- <<< "$body" >/dev/null
    if [[ -n $id ]]; then
      jq -c --arg id "$id" '. + {destinationId: $id}' <<< "$body" | call update --data-binary @- >/dev/null
    else
      call create --data-binary @- <<< "$body" >/dev/null
    fi
    ;;
  *) exit 2 ;;
esac
