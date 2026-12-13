# CLAUDE.md – CSDL Quản lý khách sạn (đồ án, đề tài 7)

Quy trình chung (tiếng Việt, kế hoạch trước khi code, khi nào hỏi…) nằm ở `~/.claude/CLAUDE.md`. File này chỉ ghi phần riêng của dự án.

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
1. ✅ Tái cấu trúc + Git + GitHub
2. Docker + Flyway (`docker compose up` là có CSDL) – cần cài Docker Desktop, hỏi tôi trước
3. Kiểm thử tự động: so số dòng từng câu với dòng "Kết quả trong báo cáo" + GitHub Actions
4. Script tự sinh bản db<>fiddle để gửi link demo
5. Azure SQL (khi cần)

Máy hiện CHƯA có SQL Server/Docker → code mới chưa chạy thật lần nào; giai đoạn 2 là lần kiểm chứng đầu tiên.
