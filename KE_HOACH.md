# KẾ HOẠCH & TIẾN ĐỘ

Phiên mới: đọc file này trước. Việc xong VÀ đã được tôi xác nhận thì xóa khỏi đây (lịch sử xem `git log`).

## Đang ở đâu
- ✅ GĐ1 xong (13/12/2026): tách `migrations/ seed/ demo/`, Git, GitHub riêng tư `duyquy2552006-debug/QL_KhachSan`, CLAUDE.md.
- ✅ GĐ2 xong (13/12/2026), CHỜ BẠN XÁC NHẬN: Docker (`docker compose up -d`) + `scripts/kiem_tra_demo.py` → cả 5 file demo + dấu tiếng Việt ĐẠT. Dùng sqlcmd thay Flyway (kế hoạch: `docs/plans/GD2_Docker.md`).
  Bạn thử: VS Code kết nối "QL_KHACHSAN (Docker)" (mật khẩu trong `.env`), chạy 1 file demo.

## Tiếp theo: GĐ3 – GitHub Actions
- Script kiểm tra đã có (`scripts/kiem_tra_demo.py`), chỉ cần workflow chạy `docker compose up -d` + script trên runner Linux (tạo `.env` từ secret hoặc mật khẩu tạm).

## Các GĐ sau
- **Demo link db<>fiddle** (kế hoạch đã trình 13/12, CHỜ DUYỆT, kể cả việc gửi code + dữ liệu mẫu lên dbfiddle.uk):
  `scripts/tao_fiddle.py` cắt file theo `GO` → ~40 khối → mặc định chỉ ghi `build/fiddle.json`; `--gui` mới POST `https://dbfiddle.uk/run?engine=sqlserver&version=2022`
  (body = mảng JSON, mỗi phần tử 1 batch) → in link vĩnh viễn, lưu `build/ket_qua.md`, báo khối lỗi + số dòng so với báo cáo. Gửi 1 lần, không lặp.
  Chưa biết: lỗi 1 khối có dừng các khối sau không; collation mặc định.
- **GĐ3** (xem "Tiếp theo") + skill kiểu `/xong-gd` cho dự án này.
- **GĐ4** gộp vào script fiddle ở trên (tự sinh lại link khi code đổi).
- **GĐ5** Azure SQL – khi cần.

## Ghi chú kỹ thuật đã biết
- Python 3.14 có sẵn; console máy là cp1258 → script in tiếng Việt phải `sys.stdout.reconfigure(encoding="utf-8")` hoặc `PYTHONIOENCODING=utf-8`.
- Docker: Docker Desktop 4.102 + WSL2 đã cài. Chờ khởi tạo xong: `docker compose wait khoitao`.
- sqlcmd cần `-I` (bật QUOTED_IDENTIFIER như SSMS); trigger ROLLBACK sinh thêm `Msg 3609` (bỏ qua khi đếm lỗi); lỗi RAISERROR = `Msg 50000`.
- `sed` của Git Bash làm mất CR khi cắt file → dùng `sed -b` hoặc chuẩn hóa lại CRLF.
