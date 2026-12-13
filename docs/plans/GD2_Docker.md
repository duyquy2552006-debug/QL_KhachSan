# GĐ2 – Docker: `docker compose up` là có CSDL QL_KHACHSAN đầy đủ

## Context
Code SQL chưa chạy thật lần nào (máy chưa có SQL Server). Mục tiêu: clone repo → `docker compose up -d` → có CSDL đủ 11 bảng, 183 dòng, view, 4 trigger; demo khớp số dòng báo cáo.
Đã chốt: dùng **sqlcmd** thay Flyway (Flyway thêm bảng `flyway_schema_history` → demo 4.1 ra 12 bảng). Flyway để GĐ5 (Azure).
Máy (đã kiểm): chưa có Docker, **chưa có WSL**; RAM 15 GB, ổ C trống 334 GB; ảo hóa đang bật → cài được.

## Nguyên tắc cho dễ bảo trì
- **Một chỗ duy nhất** cho cách gọi sqlcmd: `docker/sql.sh` (cờ chung `-C -U sa -f 65001`; máy chủ lấy từ biến `SQL_HOST`, mặc định `localhost`, `khoitao` đặt `SQL_HOST=db`; mật khẩu lấy từ biến môi trường trong container, không truyền qua dòng lệnh máy Windows). Script khởi tạo và script kiểm tra đều gọi nó.
- **Không ghi cứng số dòng mong đợi trong script**: lấy từ chính chú thích trong file demo (`-- Kết quả ...: N dòng`, `-- => Lỗi:`). Thêm demo mới chỉ cần viết đúng chú thích, không sửa script.
- **Thêm file migration/seed mới không phải sửa gì**: script tự tìm và sắp theo số phiên bản giống Flyway (V001 < V001_1 < V002), in danh sách file trước khi chạy.
- Không dùng volume lưu dữ liệu: mỗi lần khởi tạo là CSDL sạch (đúng ý `00_TaoCSDL.sql`).

## Bước 1 – Viết file (làm được trước khi có Docker)
| File | Nội dung |
|---|---|
| `docker-compose.yml` (mới) | `db`: image `mcr.microsoft.com/mssql/server:2022-latest`, `ACCEPT_EULA=Y`, mật khẩu SA từ `.env`, cổng `1433:1433`, healthcheck, gắn `./database` và `./docker` (chỉ đọc). `khoitao`: cùng image, cùng 2 thư mục gắn, `SQL_HOST=db`, chờ `db` khỏe → chạy `docker/khoi_tao.sh` rồi thoát. |
| `docker/sql.sh` (mới) | Bọc sqlcmd (xem nguyên tắc trên). |
| `docker/khoi_tao.sh` (mới) | `00_TaoCSDL.sql` ở master → các file `migrations/` + `seed/` theo phiên bản trên `QL_KHACHSAN`; lỗi thì dừng (`-b`); cuối in `KHOI TAO XONG`. |
| `.env.example` (mới) | Mật khẩu SA mẫu (SQL Server đòi ≥8 ký tự, hoa+thường+số+ký hiệu). `.env` thật đã trong `.gitignore`. |
| `.gitattributes` | Thêm `*.sh text eol=lf` (CRLF làm bash trong container lỗi). |
| `.vscode/settings.json` | Thêm 2 kết nối "(Docker)" `localhost,1433`, đăng nhập `sa`, không lưu mật khẩu. Giữ kết nối SQLEXPRESS cũ. |
| `scripts/kiem_tra_demo.py` (mới, GĐ3 dùng lại cho GitHub Actions) | 1) Khởi tạo lại CSDL (`docker compose run --rm khoitao`) cho dữ liệu sạch. 2) Mỗi file demo: cắt theo `GO`, chạy từng khối qua `docker/sql.sh`; khối có chú thích `N dòng` → so với `(N rows affected)` đầu tiên của khối; đếm lỗi `Msg 50000` cả file = số dòng `=> Lỗi:` (demo 05 = 3); lỗi ngoài dự kiến → SAI. 3) Kiểm "Thuê xe máy" hiện đúng dấu. In bảng ngắn ĐẠT/SAI, mã thoát ≠0 nếu có SAI. |
| `database/demo/01_…sql`, `02_…sql` | **Chỉ thêm 1 dòng chú thích** `-- Kết quả trong báo cáo: 11 dòng` (Bảng 4.1). Không đổi câu SQL. |
| `README.md` | Mục "Chạy bằng Docker" (lệnh có đường dẫn đầy đủ); lưu ý **demo 04 (4.8) có `DELETE FROM MONAN`** → muốn về dữ liệu gốc chạy `docker compose run --rm khoitao`; đánh dấu GĐ2; Flyway dời GĐ5. |
| `docs/plans/GD2_Docker.md` | Chép kế hoạch này vào repo. |

Không sửa file nào trong `migrations/ seed/`.

## Bước 2 – Cài WSL + Docker Desktop (CẦN BẠN, sẽ hỏi trước khi chạy)
Cần quyền admin và **khởi động lại máy**; tải ~0,6 GB + image SQL Server ~1,6 GB. Docker Desktop miễn phí cho cá nhân/học tập.
1. PowerShell quyền admin: `wsl --install --no-distribution` → khởi động lại.
2. `winget install Docker.DockerDesktop` → mở Docker Desktop, chấp nhận điều khoản, chờ "Engine running".
3. Báo mình làm tiếp.

## Bước 3 – Kiểm chứng (chạy thật)
1. Tạo `.env`; `docker compose up -d` → `docker compose logs khoitao` có danh sách 5 file + `KHOI TAO XONG`, không có `Msg`.
2. `python scripts/kiem_tra_demo.py` → tất cả ĐẠT.
3. Chạy lại lần 2 → vẫn ĐẠT (chứng minh khởi tạo lại sạch, kể cả sau DELETE của demo 04).
4. Bạn thử kết nối VS Code "QL_KHACHSAN (Docker)" và chạy 1 file demo.
Để ý khi chạy: đường dẫn sqlcmd trong image (`/opt/mssql-tools18/bin/sqlcmd`, cần `-C`); BOM đọc đúng với `-f 65001`.

## Bước 4 – Kết thúc
Commit (tiếng Việt) + push `main`; cập nhật `KE_HOACH.md`; nhắc bạn `/clear`.

---
Qua các lượt soát: đã đổi Flyway → sqlcmd (bảng thừa ở demo 4.1); thêm `eol=lf` cho `.sh`; gom cách gọi sqlcmd vào 1 file `docker/sql.sh`; bỏ ghi cứng số dòng – lấy từ chú thích demo (thêm chú thích cho 01, 02); phát hiện demo 04 có `DELETE FROM MONAN` (làm đổi dữ liệu, và làm sai cách đếm "rows affected" theo cả file) → kiểm theo từng khối `GO` và khởi tạo lại CSDL trước khi kiểm; sắp file theo phiên bản kiểu Flyway thay cho `sort -V` dễ sai với `V001_1`; `khoitao` nối tới `db` chứ không phải `localhost` → thêm biến `SQL_HOST`; cài WSL trước Docker.
