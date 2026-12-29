#!/usr/bin/env bash
# Build the database and save every query result to results/.
# Usage: ./run_all.sh [mysql options]     e.g.  ./run_all.sh -u root -p
set -euo pipefail
cd "$(dirname "$0")"
DB=${DB:-northwind}
mysql "$@" -e "DROP DATABASE IF EXISTS \`$DB\`; CREATE DATABASE \`$DB\` CHARACTER SET utf8mb4;"
for f in sql/01_schema.sql sql/02_data.sql sql/03_foreign_keys.sql; do
  echo "loading $f"; mysql "$@" --default-character-set=utf8mb4 "$DB" < "$f"
done
mkdir -p results
for q in queries/*.sql; do
  mysql "$@" --default-character-set=utf8mb4 --batch "$DB" < "$q" > "results/$(basename "$q" .sql).tsv"
  echo "$(basename "$q"): $(($(wc -l < "results/$(basename "$q" .sql).tsv") - 1)) rows"
done
