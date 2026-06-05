#!/bin/sh
set -e
TS=$(date +%s)
VOL=projekt_ai_cyferka_n8n_projekt_ai_cyferka_n8n_qdrant_data
OUT="$(pwd)/qdrant_data_backup_${TS}.tar.gz"
docker run --rm -v ${VOL}:/data -v /tmp:/backup alpine \
  sh -c "tar czf /backup/qdrant_${TS}.tar.gz -C /data ."
mv /tmp/qdrant_${TS}.tar.gz "${OUT}"
echo "Backup saved: ${OUT}"
