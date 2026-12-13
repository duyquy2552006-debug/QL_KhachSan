# KẾ HOẠCH & TIẾN ĐỘ

Phiên mới: đọc file này trước. Việc xong VÀ đã được tôi xác nhận thì xóa khỏi đây (lịch sử xem `git log`).

## Đang ở đâu
- ✅ GĐ1 xong (13/12/2026): tách `migrations/ seed/ demo/`, Git, GitHub riêng tư `duyquy2552006-debug/QL_KhachSan`, CLAUDE.md.
- ✅ GĐ2 xong (13/12/2026): Docker + `scripts/kiem_tra_demo.py` (sqlcmd thay Flyway).
- ✅ GĐ3 xong (13/12/2026), CHỜ BẠN XÁC NHẬN: GitHub Actions `.github/workflows/kiem_tra.yml` tự kiểm tra mỗi lần push; skill `/xong-gd` cho bước kết thúc GĐ.
  ⛔ Actions CHƯA CHẠY ĐƯỢC: GitHub báo "recent account payments have failed or your spending limit needs to be increased" (job không khởi động, lỗi tài khoản, không phải lỗi code). Chờ bạn xử lý Billing → bấm Run workflow lại.
  Ở máy: `kiem_tra_demo.py` vẫn 6 ĐẠT. Bạn thử: gõ `/xong-gd` trong Claude Code thấy gợi ý.

## Tiếp theo: demo link db<>fiddle (CHỜ DUYỆT, kể cả việc gửi code + dữ liệu mẫu lên dbfiddle.uk)
Kế hoạch đã trình 13/12:
  `scripts/tao_fiddle.py` cắt file theo `GO` → ~40 khối → mặc định chỉ ghi `build/fiddle.json`; `--gui` mới POST `https://dbfiddle.uk/run?engine=sqlserver&version=2022`
  (body = mảng JSON, mỗi phần tử 1 batch) → in link vĩnh viễn, lưu `build/ket_qua.md`, báo khối lỗi + số dòng so với báo cáo. Gửi 1 lần, không lặp.
  Chưa biết: lỗi 1 khối có dừng các khối sau không; collation mặc định.

## Các GĐ sau
- **GĐ4** gộp vào script fiddle ở trên (tự sinh lại link khi code đổi).
- **GĐ5** Azure SQL – khi cần.

## Ghi chú kỹ thuật đã biết
- Python 3.14 có sẵn; console máy là cp1258 → script in tiếng Việt phải `sys.stdout.reconfigure(encoding="utf-8")` hoặc `PYTHONIOENCODING=utf-8`.
- Docker: Docker Desktop 4.102 + WSL2 đã cài. Chờ khởi tạo xong: `docker compose wait khoitao`.
- sqlcmd cần `-I` (bật QUOTED_IDENTIFIER như SSMS); trigger ROLLBACK sinh thêm `Msg 3609` (bỏ qua khi đếm lỗi); lỗi RAISERROR = `Msg 50000`.
- `sed` của Git Bash làm mất CR khi cắt file → dùng `sed -b` hoặc chuẩn hóa lại CRLF.
