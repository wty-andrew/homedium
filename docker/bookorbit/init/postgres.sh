#!/bin/sh
set -eu

: "${BOOKORBIT_DB_PASSWORD:?BOOKORBIT_DB_PASSWORD not set}"

psql -v ON_ERROR_STOP=1 --dbname=postgres -v pw="$BOOKORBIT_DB_PASSWORD" <<'EOSQL'
SELECT format('CREATE ROLE bookorbit LOGIN PASSWORD %L', :'pw')
WHERE NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'bookorbit')
\gexec
SELECT format('ALTER ROLE bookorbit PASSWORD %L', :'pw')
\gexec

SELECT 'CREATE DATABASE bookorbit OWNER bookorbit'
WHERE NOT EXISTS (SELECT 1 FROM pg_database WHERE datname = 'bookorbit')
\gexec
EOSQL

# vector is not a trusted extension, so the app's own CREATE EXTENSION would need
# superuser; creating them here turns the app's call into a no-op.
psql -v ON_ERROR_STOP=1 --dbname=bookorbit <<'EOSQL'
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE EXTENSION IF NOT EXISTS unaccent;
CREATE EXTENSION IF NOT EXISTS vector;
EOSQL
