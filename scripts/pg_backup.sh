#!/bin/bash
D=$(date +%F)

# execution_data — отладочный лог n8n, а не данные бизнеса. Восстанавливать его незачем,
# а при включённом показе успешных выполнений он раздувает архив с 14 МБ до 2 ГБ.
docker exec vocal-crm-postgres-1 pg_dump -U crm_admin -d n8n \
  --exclude-table-data='public.execution_data' --exclude-table-data='public.execution_entity' | gzip > /opt/backups/n8n_$D.sql.gz

docker exec vocal-crm-postgres-1 pg_dump -U crm_admin -d nocodb_meta \
  --exclude-table-data='public.nc_audit_v2' | gzip > /opt/backups/nocodb_$D.sql.gz

find /opt/backups -name '*.sql.gz' -mtime +14 -delete
