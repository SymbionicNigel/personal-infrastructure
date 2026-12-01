#!/usr/bin/env bash

# Intended to be ran from /linode/environments/dokploy.
# Encryption of dokploy/.env into chezmoi is owned by production.sh (the
# script that creates it), matching the bootstrap.sh / production.sh pattern.
set -euo pipefail
load_env() {
  set -a
  # shellcheck source=/dev/null
  source .env || exit 1
  set +a
}
load_env

backup_credential() (
  cd ../production || exit 1
  load_env
  terraform output -json "$1" | jq -ser 'if length == 1 then .[0] else null end | strings | select(length > 0)'
)
TF_VAR_DOKPLOY_BACKUP_ACCESS_KEY_ID=$(backup_credential dokploy_backups_access_key)
TF_VAR_DOKPLOY_BACKUP_SECRET_ACCESS_KEY=$(backup_credential dokploy_backups_secret_key)
export TF_VAR_DOKPLOY_BACKUP_ACCESS_KEY_ID TF_VAR_DOKPLOY_BACKUP_SECRET_ACCESS_KEY

# Owner of this repository drives the GHCR image namespace. CI provides it
# directly; locally `gh repo view` resolves it from the origin remote.
# Lowercased because GHCR paths must be lowercase.
OWNER="${GITHUB_REPOSITORY_OWNER:-$(gh repo view --json owner --jq '.owner.login')}"
: "${OWNER:?could not determine repo owner (set GITHUB_REPOSITORY_OWNER or run gh auth login)}"
export TF_VAR_GHCR_OWNER="${OWNER,,}"

terraform init -backend-config=backend.hcl

# TF_DETECT_CHANGES=true (CI plan job) runs plan with -detailed-exitcode and
# propagates terraform's rc (0 none, 2 changes, 1 error) for the apply gate.
if [ "${TF_DETECT_CHANGES:-false}" = "true" ]; then
  set +e
  terraform plan -input=false -detailed-exitcode
  rc=$?
  set -e
  exit "$rc"
fi

# TF_PLAN_ONLY=true is a read-only plan for local use; skips apply.
if [ "${TF_PLAN_ONLY:-false}" = "true" ]; then
  terraform plan -input=false
  exit 0
fi
terraform apply -input=false -auto-approve
