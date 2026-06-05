#!/bin/sh
set -e
host="${DB_POSTGRESDB_HOST:-postgres}"
user="${DB_POSTGRESDB_USER:-postgres}"
db="${DB_POSTGRESDB_DATABASE:-projekt_ai}"
echo "Waiting for postgres at $host..."
until pg_isready -h "$host" -U "$user" -d "$db"; do
  sleep 2
done
echo "Postgres is ready, starting command..."
exec "$@"
