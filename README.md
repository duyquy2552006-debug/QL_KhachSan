# CSDL Quản lý khách sạn (Đề tài số 7)

Code SQL Server (T-SQL) lấy nguyên văn từ mục 4 của báo cáo. Code được tổ chức để dùng lâu dài: một bộ code gốc duy nhất, chạy được ở máy cá nhân, trong Docker, trên db<>fiddle và trên Azure SQL.

## Cấu trúc thư mục

```
database/
├─ 00_TaoCSDL.sql            Tạo (lại) CSDL QL_KHACHSAN, collation Vietnamese_CI_AS. Chỉ dùng ở máy cá nhân / Docker.
├─ migrations/               CẤU TRÚC CSDL: bảng, view, trigger
│   V001__TaoBang.sql
│   V002__View_HoaDon.sql
│   V003__Trigger_RBTV.sql
├─ seed/                     DỮ LIỆU MẪU: chỉ dùng cho máy cá nhân và demo
│   V001_1__DuLieuMau.sql
└─ demo/                     CÁC CÂU TRUY VẤN ĐỂ TRÌNH BÀY (không thay đổi cấu trúc)
    01_XemBang_4.1.sql
    02_DemSoDong_4.2.sql
    03_TruyVan_4.3.sql
    04_KhungNhin_ThongKe_4.4-4.9.sql
    05_KiemTraTrigger_4.10.sql
docker/                      khoi_tao.sh (tạo lại CSDL), sql.sh (cách gọi sqlcmd chung)
scripts/kiem_tra_demo.py     Chạy các file demo trong Docker, so số dòng với báo cáo
docker-compose.yml, .env.example
```

Các file trong `migrations/`, `seed/` và `demo/` **không có** lệnh `CREATE DATABASE` hay `USE`. Bạn chọn CSDL khi kết nối. Nhờ vậy cùng một bộ code chạy được cả trên Azure SQL và db<>fiddle, là những nơi không cho dùng hai lệnh này.

## Đối chiếu với báo cáo

| Mục báo cáo | File | Ghi chú |
|---|---|---|
| 4.1 Tạo CSDL, 11 bảng, RB1–RB13 | `00_TaoCSDL.sql` + `migrations/V001__TaoBang.sql` | Xem danh sách bảng: `demo/01_XemBang_4.1.sql` |
| 4.2 Dữ liệu mẫu (183 dòng) | `seed/V001_1__DuLieuMau.sql` | Đếm số dòng: `demo/02_DemSoDong_4.2.sql` |
| 4.3 16 câu truy vấn câu 3 | `demo/03_TruyVan_4.3.sql` | Mỗi câu có dòng *Kết quả trong báo cáo* |
| 4.4 View `V_HOADON` | `migrations/V002__View_HoaDon.sql` | Xem kết quả: `demo/04_…` câu 4.4 |
| 4.5–4.9 Thống kê, xóa món | `demo/04_KhungNhin_ThongKe_4.4-4.9.sql` | Câu 4.8 **xóa thật** 2 món |
| 4.10 Trigger RB14–RB18 | `migrations/V003__Trigger_RBTV.sql` | Kiểm tra: `demo/05_KiemTraTrigger_4.10.sql` |

Bản 6 file gốc (`01_…` → `06_…`) vẫn nằm trong Git ở tag **`ban-goc-bao-cao`**. Dòng *Nguồn: …* ở đầu mỗi file mới cho biết đoạn đó lấy từ dòng nào của file gốc. Xem lại bản gốc bằng lệnh `git checkout ban-goc-bao-cao`, quay lại bản mới bằng `git checkout main`.

## Thứ tự chạy

Tạo CSDL mới từ đầu (hoặc làm mới để demo lại):

1. `database/00_TaoCSDL.sql`
2. Các file có số phiên bản **theo thứ tự số**, gộp cả `migrations/` lẫn `seed/`:
   1. `V001__TaoBang.sql`
   2. `V001_1__DuLieuMau.sql` (nạp dữ liệu trước khi có view và trigger, giống thứ tự gốc)
   3. `V002__View_HoaDon.sql`
   4. `V003__Trigger_RBTV.sql`
3. Các file trong `demo/` theo thứ tự `01` → `05`.

## Chạy bằng Docker (không cần cài SQL Server)

Cần **Docker Desktop** đang chạy. Lệnh chạy trong thư mục gốc của repo (thư mục chứa `docker-compose.yml`).

1. Lần đầu: chép `.env.example` thành `.env` rồi đổi mật khẩu (`copy .env.example .env`).
2. `docker compose up -d`: bật SQL Server 2022 (cổng 1433), sau đó dịch vụ `khoitao` tự chạy `00_TaoCSDL.sql` + các file `V…` theo thứ tự phiên bản.
3. Xem kết quả khởi tạo: `docker compose logs khoitao`, cuối log phải có `KHOI TAO XONG`.
4. Kiểm tra tự động các file demo (so số dòng với báo cáo, đếm 3 lỗi trigger): `python scripts/kiem_tra_demo.py`.
5. Kết nối từ VS Code: chọn **"QL_KHACHSAN (Docker)"** (user `sa`, mật khẩu trong `.env`).
6. Muốn có lại dữ liệu ban đầu (ví dụ sau câu 4.8 xóa món ăn): `docker compose run --rm khoitao`.
7. Tắt: `docker compose down`. Dữ liệu không được giữ lại; lần `up` sau CSDL được tạo lại từ đầu.

Script khởi tạo tự tìm file mới trong `migrations/` và `seed/`, nên không phải sửa gì khi thêm file. Mọi lệnh sqlcmd đều đi qua `docker/sql.sh`.

## Chạy bằng VS Code (máy đã cài SQL Server Express)

1. Cài **SQL Server Express** (bản Basic) và extension **SQL Server (mssql)**. Khi mở thư mục này, VS Code sẽ gợi ý cài extension.
2. Thư mục đã có sẵn 2 kết nối trong `.vscode/settings.json`, cùng trỏ tới `localhost\SQLEXPRESS` với Windows Authentication. Nếu server của bạn tên khác thì sửa trong file đó.
   - **"master (SQLEXPRESS)"**: chỉ dùng để chạy `00_TaoCSDL.sql`, vì lúc đó CSDL `QL_KHACHSAN` có thể chưa tồn tại.
   - **"QL_KHACHSAN (SQLEXPRESS)"**: dùng cho tất cả các file còn lại.
3. Mở `00_TaoCSDL.sql`, bấm `Ctrl+Shift+E` và chọn kết nối **master**. Sau đó lần lượt chạy các file còn lại theo thứ tự ở mục trên với kết nối **QL_KHACHSAN**.
4. Khi demo từng câu: **bôi đen câu** rồi bấm `Ctrl+Shift+E`. Kết quả hiện ở *Query Results*, còn lỗi và thông báo nằm ở tab *Messages*.

**Ghi chú khi demo:**
- `demo/05_…`: cả 3 lệnh INSERT đều phải **báo lỗi đỏ**. Đó là kết quả đúng, vì trigger đã chặn dữ liệu sai.
- `demo/04_…` câu 4.8 xóa thật 2 món. Muốn có lại dữ liệu ban đầu thì chạy lại từ bước 1.

## Kiểm tra tự động trên GitHub

Mỗi lần push lên `main` có đổi `database/`, `docker/`, `scripts/` hoặc `docker-compose.yml`, GitHub tự bật SQL Server, tạo CSDL rồi chạy `scripts/kiem_tra_demo.py` (file `.github/workflows/kiem_tra.yml`). Xem kết quả ở tab **Actions** của repo: ✓ xanh là đạt, ✗ đỏ là có câu ra sai số dòng. Muốn chạy lại bằng tay: tab Actions → *Kiem tra CSDL* → *Run workflow*.

## Gửi sang máy khác (không cần GitHub)

1. Trên máy này, đóng gói code của lần commit mới nhất (không kèm `.env`):
   `git -C C:\Users\duyqu\Downloads\Demo_QL_KhachSan\Demo_QL_KhachSan archive --format=zip --prefix=QL_KhachSan/ -o C:\Users\duyqu\Downloads\QL_KhachSan.zip HEAD`
2. Máy kia cài Docker Desktop (xem mục "Chạy bằng Docker") rồi giải nén vào `C:\`.
3. Mở CMD, chạy `cd /d C:\QL_KhachSan`, `copy .env.example .env`, rồi `docker compose up -d`.

Dùng file zip này, không chép thẳng thư mục: chép thẳng có thể đổi kiểu xuống dòng của file `.sh`, làm bước tạo CSDL bị lỗi.

## Quy tắc khi phát triển tiếp

1. **Không sửa file migration đã chạy.** Muốn đổi cấu trúc thì thêm file mới với số tiếp theo, ví dụ `V004__ThemCotEmail_KhachHang.sql`.
2. **Dữ liệu mẫu** để trong `seed/`, **câu demo hoặc báo cáo** để trong `demo/`. Không trộn lẫn với cấu trúc.
3. **Không đưa mật khẩu hay chuỗi kết nối vào Git.** File `.env` và `*.local.json` đã nằm trong `.gitignore`.
4. File SQL lưu dạng **UTF-8 có BOM**, xuống dòng kiểu Windows (CRLF), để tiếng Việt không bị lỗi font.

## Lộ trình

- [x] **Giai đoạn 1**: tái cấu trúc thư mục, quản lý bằng Git
- [x] **Giai đoạn 2**: Docker (`docker compose up` là có CSDL đầy đủ). Dùng sqlcmd thay Flyway, vì bảng `flyway_schema_history` làm demo 4.1 ra 12 bảng. Flyway để lại cho giai đoạn 5.
- [x] **Giai đoạn 3**: kiểm thử tự động (so số dòng với báo cáo) + GitHub Actions
- [ ] **Giai đoạn 4**: tự sinh bản db<>fiddle để gửi link demo
- [ ] **Giai đoạn 5**: triển khai lên Azure SQL (khi cần)

## Lỗi thường gặp

| Lỗi | Cách xử lý |
|---|---|
| Không kết nối được, *server was not found* | Kiểm tra tên server. Mở `services.msc` và xem dịch vụ **SQL Server (SQLEXPRESS)** đã *Running* chưa, chưa thì bấm *Start*. |
| Lỗi chứng chỉ (*certificate chain… not trusted*) | Bật **Trust server certificate** trong kết nối. |
| *Invalid object name …* | Đang kết nối nhầm CSDL (thường là `master`), hoặc chưa chạy đủ các bước trước. Kiểm tra CSDL đang chọn ở thanh trạng thái dưới cùng VS Code. |
| *There is already an object named …* | Chạy lại từ `00_TaoCSDL.sql`. |
| Docker: `khoitao` báo *Login failed for user 'sa'* | Mật khẩu trong `.env` chưa đủ mạnh, nên SQL Server không khởi động được. Đổi mật khẩu rồi chạy `docker compose down` và `docker compose up -d`. |
| Docker: *port is already allocated* (cổng 1433) | Có một SQL Server khác đang dùng cổng 1433. Tắt nó, hoặc đổi `"1433:1433"` thành `"1434:1433"` trong `docker-compose.yml`. |
| Chữ tiếng Việt bị lỗi font | Góc phải dưới VS Code phải hiện `UTF-8 with BOM`. |
