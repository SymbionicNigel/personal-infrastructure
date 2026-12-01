#!/usr/bin/env bash
set -euo pipefail
umask 077

cd "$(git rev-parse --show-toplevel)"
compose() (
    cd compose
    local project
    project=$(printf '%s' "$PWD" | git hash-object --stdin)
    docker --context default compose -p "orca-$project" "$@"
)

case ${1:-} in
    setup) ;;
    archive) compose down; exit ;;
    logs)
        until compose port iris 3000 >/dev/null 2>&1; do sleep 2; done
        compose logs --follow --tail=50
        exit ;;
    compose) shift; compose "$@"; exit ;;
    *) printf 'Usage: %s setup|archive|logs|compose [args...]\n' "$0" >&2; exit 2 ;;
esac

git submodule update --init -- dotfile-utils .secrets

shopt -s expand_aliases
source ./dotfile-utils/scripts/source_bitwarden_session.sh
czm apply

(cd iris && pnpm install --frozen-lockfile)
(cd astarte && uv sync --locked --no-python-downloads)
compose up --build --wait
compose ps
address=$(compose port iris 3000)
"${ORCA_CLI_COMMAND:-orca-ide}" tab create --url "http://$address"
