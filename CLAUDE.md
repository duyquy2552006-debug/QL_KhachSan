# CLAUDE.md – CSDL Quản lý khách sạn (đồ án, đề tài 7)

Quy trình chung (tiếng Việt, kế hoạch trước khi code, khi nào hỏi…) nằm ở `~/.claude/CLAUDE.md`. File này chỉ ghi phần riêng của dự án.

## Quy trình mỗi giai đoạn (GĐ)
1. Phiên mới: đọc `KE_HOACH.md` (tiến độ + việc tiếp theo). Đã đọc trong phiên thì không đọc lại.
2. Vào plan mode, viết kế hoạch (lưu ở `docs/plans/`), soát 2–3 lượt, trình tôi duyệt. Khi duyệt có thể chọn "clear context" để làm trong ngữ cảnh sạch.
3. Làm → kiểm chứng (chạy thật, không chỉ đọc code).
4. Kết thúc GĐ: chạy skill `/xong-gd` (kiểm tra, commit, push, chờ GitHub Actions, cập nhật `KE_HOACH.md`, báo tôi thử, nhắc `/clear`).

## Dự án
- SQL Server (T-SQL). Code lấy NGUYÊN VĂN từ mục 4 báo cáo: không tự ý đổi câu SQL; muốn đổi thì hỏi tôi.
- Cấu trúc, thứ tự chạy, bảng đối chiếu mục báo cáo: README.md. Bản 6 file gốc: tag `ban-goc-bao-cao`.
- GitHub (riêng tư): duyquy2552006-debug/QL_KhachSan, nhánh `main`.

## Quy tắc code SQL
- `migrations/`, `seed/`, `demo/` KHÔNG chứa `CREATE DATABASE` hay `USE` (để chạy được trên Azure SQL, db<>fiddle). Chỉ `database/00_TaoCSDL.sql` được dùng.
- File migration đã có thì không sửa. Đổi cấu trúc → thêm `V00x__TenNgan.sql` mới.
- Dữ liệu mẫu ở `seed/` (số phiên bản `V001_1` để nạp trước view, trigger). Câu trình bày ở `demo/`.
- File SQL: UTF-8 có BOM, xuống dòng CRLF.

## Tiết kiệm token
- `seed/V001_1__DuLieuMau.sql` (185 dòng INSERT): không đọc cả file. Tìm (Grep) đúng bảng/mã cần xem.

## Lộ trình
Tiến độ và việc tiếp theo: `KE_HOACH.md` (không chép lại ở đây).
