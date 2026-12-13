# KẾ HOẠCH & TIẾN ĐỘ

Phiên mới: đọc file này trước. Việc xong VÀ đã được tôi xác nhận thì xóa khỏi đây (lịch sử xem `git log`).

## Đang ở đâu
- ✅ GĐ1 xong (13/12/2026): tách `migrations/ seed/ demo/`, Git, GitHub riêng tư `duyquy2552006-debug/QL_KhachSan`, CLAUDE.md.
- ⚠️ Code mới CHƯA chạy thật lần nào (máy chưa có SQL Server/Docker).

## Tiếp theo: GĐ2 – Docker + Flyway
Mục tiêu: clone repo → `docker compose up` → có CSDL QL_KHACHSAN đủ bảng, dữ liệu, view, trigger.

Hướng đã chốt (chi tiết: lên kế hoạch ở plan mode, soát 2–3 lượt, tôi duyệt rồi mới làm):
- Cài Docker Desktop (`winget install Docker.DockerDesktop`; cần quyền admin, WSL2, có thể khởi động lại máy) → HỎI TÔI trước khi cài.
- `docker-compose.yml`: SQL Server 2022 (image `mcr.microsoft.com/mssql/server:2022-latest`) + bước chạy `database/00_TaoCSDL.sql` + Flyway chạy `migrations/` và `seed/` (gộp theo số phiên bản).
- Mật khẩu SA trong `.env` (đã có trong .gitignore), commit `.env.example`.
- Thêm kết nối VS Code `localhost,1433` vào `.vscode/settings.json`.
- Kiểm chứng: chạy các file `demo/`, đối chiếu dòng "Kết quả trong báo cáo: N dòng"; demo 05 phải có đúng 3 lỗi trigger.
- Cần kiểm khi làm: seed nạp TRƯỚC trigger (`V001_1`) có lỗi gì không; Flyway có hiểu `GO` (SQL Server) không.

## Các GĐ sau
- **Demo link db<>fiddle** (kế hoạch đã trình 13/12, CHỜ DUYỆT, kể cả việc gửi code + dữ liệu mẫu lên dbfiddle.uk):
  `scripts/tao_fiddle.py` cắt file theo `GO` → ~40 khối → mặc định chỉ ghi `build/fiddle.json`; `--gui` mới POST `https://dbfiddle.uk/run?engine=sqlserver&version=2022`
  (body = mảng JSON, mỗi phần tử 1 batch) → in link vĩnh viễn, lưu `build/ket_qua.md`, báo khối lỗi + số dòng so với báo cáo. Gửi 1 lần, không lặp.
  Chưa biết: lỗi 1 khối có dừng các khối sau không; collation mặc định.
- **GĐ3** kiểm thử tự động (so số dòng với báo cáo) + GitHub Actions; skill kiểu `/xong-gd` cho dự án này.
- **GĐ4** gộp vào script fiddle ở trên (tự sinh lại link khi code đổi).
- **GĐ5** Azure SQL – khi cần.

## Ghi chú kỹ thuật đã biết
- Python 3.14 có sẵn; console máy là cp1258 → script in tiếng Việt phải `sys.stdout.reconfigure(encoding="utf-8")` hoặc `PYTHONIOENCODING=utf-8`.
- `sed` của Git Bash làm mất CR khi cắt file → dùng `sed -b` hoặc chuẩn hóa lại CRLF.
