#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/../../" && pwd)"

if [ -f "${ROOT_DIR}/.env" ]; then
  set -a
  # shellcheck disable=SC1091
  source "${ROOT_DIR}/.env"
  set +a
fi

: "${DB_HOST:=localhost}"
: "${DB_PORT:=5432}"
: "${DB_NAME:?DB_NAME is required}"

: "${POSTGRES_USER:?POSTGRES_USER is required}"
: "${POSTGRES_PASSWORD:?POSTGRES_PASSWORD is required}"

: "${DB_APP_USER:=app_user}"
: "${DB_APP_PASSWORD:?DB_APP_PASSWORD is required}"
: "${DB_AI_USER:=ai_user}"
: "${DB_AI_PASSWORD:?DB_AI_PASSWORD is required}"

: "${DB_APP_SCHEMA:=app}"
: "${DB_AI_INTERACT_SCHEMA:=aii}"
: "${DB_CHECKPOINT_SCHEMA:=chpt}"

docker compose -f "${ROOT_DIR}/docker-compose.yml" exec -T \
  -e PGPASSWORD="${POSTGRES_PASSWORD}" \
  -e app_password="${DB_APP_PASSWORD}" \
  -e ai_password="${DB_AI_PASSWORD}" \
  db psql \
    -U "${POSTGRES_USER}" \
    -d "${DB_NAME}" \
    -v ON_ERROR_STOP=1 \
    -v db_name="${DB_NAME}" \
    -v app_user="${DB_APP_USER}" \
    -v ai_user="${DB_AI_USER}" \
    -v app_schema="${DB_APP_SCHEMA}" \
    -v aii_schema="${DB_AI_INTERACT_SCHEMA}" \
    -v chpt_schema="${DB_CHECKPOINT_SCHEMA}" < "${SCRIPT_DIR}/01_bootstrap.sql"