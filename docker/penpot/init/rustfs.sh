#!/bin/sh
set -eu

: "${RUSTFS_HOST:?RUSTFS_HOST not set}"
: "${RUSTFS_ACCESS_KEY:?RUSTFS_ACCESS_KEY not set}"
: "${RUSTFS_SECRET_KEY:?RUSTFS_SECRET_KEY not set}"

rc alias set local "$RUSTFS_HOST" "$RUSTFS_ACCESS_KEY" "$RUSTFS_SECRET_KEY"
rc bucket create --ignore-existing local/penpot
