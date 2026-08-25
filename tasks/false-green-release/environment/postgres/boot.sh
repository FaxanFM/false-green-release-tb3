#!/bin/sh
set -eu

if [ ! -s "${PGDATA}/PG_VERSION" ]; then
    cp -a /var/lib/postgresql/seed/. "${PGDATA}/"
    chown -R postgres:postgres "${PGDATA}"
    chmod 700 "${PGDATA}"
fi

exec docker-entrypoint.sh postgres

