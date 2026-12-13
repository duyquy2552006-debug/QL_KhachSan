#!/bin/bash
# Tạo lại CSDL QL_KHACHSAN từ đầu: 00_TaoCSDL.sql rồi migrations/ + seed/ theo số phiên bản.
# Chạy tự động khi `docker compose up`; chạy lại bằng tay: docker compose run --rm khoitao
# Thêm file V00x__*.sql mới vào migrations/ hoặc seed/ thì KHÔNG cần sửa file này.
set -euo pipefail
SQL="bash /docker/sql.sh"

echo "== database/00_TaoCSDL.sql"
$SQL -b -i /database/00_TaoCSDL.sql

# Sắp theo phiên bản giống Flyway: V001 < V001_1 < V002 (V001_1 -> 001.1)
for f in /database/migrations/V*.sql /database/seed/V*.sql; do
    ten=$(basename "$f")
    pb=${ten%%__*}; pb=${pb#V}
    printf '%s\t%s\n' "${pb//_/.}" "$f"
done | sort -t $'\t' -k1,1V | cut -f2 | while read -r f; do
    echo "== ${f#/}"
    $SQL -b -d QL_KHACHSAN -i "$f"
done

echo "KHOI TAO XONG"
