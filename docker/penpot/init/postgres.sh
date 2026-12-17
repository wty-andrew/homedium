#!/bin/sh
set -eu

: "${PENPOT_DB_PASSWORD:?PENPOT_DB_PASSWORD not set}"

psql -v ON_ERROR_STOP=1 --dbname=postgres -v pw="$PENPOT_DB_PASSWORD" <<'EOSQL'
SELECT format('CREATE ROLE penpot LOGIN PASSWORD %L', :'pw')
WHERE NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'penpot')
\gexec
SELECT format('ALTER ROLE penpot PASSWORD %L', :'pw')
\gexec

SELECT 'CREATE DATABASE penpot OWNER penpot'
WHERE NOT EXISTS (SELECT 1 FROM pg_database WHERE datname = 'penpot')
\gexec
EOSQL
