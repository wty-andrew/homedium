#!/bin/sh
set -eu

: "${VAULTWARDEN_DB_PASSWORD:?VAULTWARDEN_DB_PASSWORD not set}"

psql -v ON_ERROR_STOP=1 --dbname=postgres -v pw="$VAULTWARDEN_DB_PASSWORD" <<'EOSQL'
SELECT format('CREATE ROLE vaultwarden LOGIN PASSWORD %L', :'pw')
WHERE NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'vaultwarden')
\gexec
SELECT format('ALTER ROLE vaultwarden PASSWORD %L', :'pw')
\gexec

SELECT 'CREATE DATABASE vaultwarden OWNER vaultwarden'
WHERE NOT EXISTS (SELECT 1 FROM pg_database WHERE datname = 'vaultwarden')
\gexec
EOSQL
