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

(
    set +x
    czm() { command chezmoi --config ./.chezmoi.toml "$@"; }
    export BW_NOINTERACTION=true
    if ! bw unlock --check >/dev/null 2>&1; then
        unset BW_SESSION
        if [[ -z ${BW_PASSWORD:-} || -z ${BW_CLIENTID:-} || -z ${BW_CLIENTSECRET:-} ]]; then
            if [[ -s .env.bitwarden ]]; then
                source ./.env.bitwarden
            else
                bootstrap_env=$(czm cat --no-tty .env.bitwarden)
                source /dev/stdin <<< "$bootstrap_env"
                unset bootstrap_env
            fi
        fi
        export BW_PASSWORD BW_CLIENTID BW_CLIENTSECRET
        bw login --check >/dev/null 2>&1 || bw login --apikey >/dev/null
        BW_SESSION=$(bw unlock --raw --passwordenv BW_PASSWORD)
        export BW_SESSION
    fi
    czm apply --no-tty
    test -s .env.mcp
) </dev/null

(cd iris && pnpm install --frozen-lockfile)
(
    cd astarte
    uv python install "$(<.python-version)"
    uv sync --locked
    uv run --frozen python scripts/emit_openapi.py
)
(cd iris && pnpm typegen:api)
compose up --build --wait
compose exec -T iris pnpm typegen:db
compose ps
address=$(compose port iris 3000)
"${ORCA_CLI_COMMAND:-orca-ide}" tab create --url "http://$address"
