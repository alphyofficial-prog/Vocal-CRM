#!/bin/bash
# Создаёт отдельную БД под метаданные NocoDB при первой инициализации Postgres.
# n8n использует основную БД (POSTGRES_DB), NocoDB — nocodb_meta.
set -e
psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL
    CREATE DATABASE nocodb_meta;
    GRANT ALL PRIVILEGES ON DATABASE nocodb_meta TO $POSTGRES_USER;
EOSQL
