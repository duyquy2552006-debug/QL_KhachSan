#!/bin/bash
# Bọc sqlcmd: mọi lệnh gọi SQL Server trong container đều đi qua file này (sửa cách kết nối chỉ ở đây).
# Dùng: bash /docker/sql.sh [tham số sqlcmd khác], ví dụ: bash /docker/sql.sh -d QL_KHACHSAN -i file.sql
#   -C        tin chứng chỉ tự ký của SQL Server trong Docker
#   -I        bật QUOTED_IDENTIFIER giống SSMS / VS Code (sqlcmd mặc định tắt)
#   -f 65001  đọc/ghi UTF-8 để tiếng Việt đúng dấu
# Máy chủ: biến SQL_HOST (mặc định localhost). Mật khẩu: biến MSSQL_SA_PASSWORD (từ file .env).
export SQLCMDPASSWORD="$MSSQL_SA_PASSWORD"
exec /opt/mssql-tools18/bin/sqlcmd -C -I -f 65001 -S "${SQL_HOST:-localhost}" -U sa "$@"
