# Demo CSDL Quản lý khách sạn (Đề tài số 7) trên VS Code

Toàn bộ code trong thư mục này lấy nguyên văn từ mục 4 của báo cáo. Code được tách thành 6 bước để chạy và trình bày lần lượt.

| File | Nội dung | Mục báo cáo |
|---|---|---|
| `01_TaoCSDL_TaoBang.sql` | Tạo CSDL `QL_KHACHSAN` và 11 bảng (kèm RB1–RB13: khóa chính, khóa ngoại, CHECK, UNIQUE) | 4.1 |
| `02_NhapDuLieu.sql` | Nhập 183 dòng dữ liệu mẫu, cuối file có câu đếm số dòng từng bảng | 4.2 |
| `03_TruyVan_Cau3.sql` | 16 câu truy vấn của câu 3, có ghi kết quả trong báo cáo để đối chiếu | 4.3 |
| `04_Cau4_KhungNhin_ThongKe.sql` | View hóa đơn `V_HOADON`, top 3 món, doanh thu theo năm, khách thân thiết, xóa món, tình trạng phòng theo tầng | 4.4–4.9 |
| `05_RBTV_Trigger.sql` | 4 trigger cài RB14–RB18 | 4.10 |
| `06_KiemTraTrigger.sql` | 3 lệnh cố ý vi phạm để chứng minh trigger chặn được | 4.10 |

---

## 1. Cài đặt (chỉ làm một lần)

1. **SQL Server**: máy phải có SQL Server đang chạy. Nếu chưa có, tải bản **Express** (miễn phí) ở trang *SQL Server Downloads* của Microsoft và cài kiểu *Basic*. Khi cài xong, bộ cài sẽ hiện tên server, thường là `localhost\SQLEXPRESS`.
2. **VS Code**: vào *File → Open Folder…* và chọn thư mục này.
3. **Extension**: góc phải dưới sẽ hiện gợi ý cài extension **SQL Server (mssql)** của Microsoft. Bấm *Install*. Nếu không thấy gợi ý thì mở tab Extensions (`Ctrl+Shift+X`) và tìm `mssql`.

## 2. Kết nối tới SQL Server

1. Bấm biểu tượng **SQL Server** ở thanh bên trái, chọn **Add Connection**.
2. Điền như sau:
   - **Server name**: `localhost\SQLEXPRESS` nếu cài bản Express. Nếu cài bản Developer hoặc bản đầy đủ thì điền `localhost`.
   - **Authentication type**: *Windows Authentication*
   - **Trust server certificate**: bật (tick)
   - **Database**: để trống
3. Bấm *Connect*. Kết nối thành công thì kết nối đó hiện ở thanh bên.

## 3. Chạy demo

Mở từng file theo thứ tự **01 → 06** rồi làm như sau:

- Bấm `Ctrl+Shift+E` để **chạy cả file**. Nếu VS Code hỏi chọn kết nối thì chọn kết nối vừa tạo.
- **Bôi đen một câu** rồi bấm `Ctrl+Shift+E` để **chỉ chạy câu đó**. Cách này hợp để demo từng câu hỏi trước giảng viên.
- Kết quả hiện ở khung *Query Results*, còn thông báo và lỗi nằm ở tab *Messages*.

**Ghi chú:**
- Ở file **06**, cả 3 lệnh đều phải **báo lỗi màu đỏ**. Đó là kết quả đúng, vì trigger đã chặn dữ liệu sai.
- Ở file **04**, câu 4.8 **xóa thật** 2 món ăn chưa từng được gọi.
- Muốn làm mới toàn bộ dữ liệu thì chạy lại **01** rồi **02**. Nếu cần trigger thì chạy thêm **05**.

## 4. Gợi ý trình tự trình bày (khoảng 10 phút)

1. **01**: tạo CSDL. Chỉ ra cột tiếng Việt dùng `NVARCHAR`, collation `Vietnamese_CI_AS`, và các ràng buộc được đặt tên `PK_`, `FK_`, `CK_`, `UQ_`.
2. **02**: nhập dữ liệu. Chạy câu đếm ở cuối file để cho thấy 11 bảng có đủ 183 dòng.
3. **03**: chọn 4–5 câu tiêu biểu để chạy riêng và đối chiếu với dòng *Kết quả trong báo cáo*:
   - 3.4: khách đang ở
   - 3.5: `TOP 1 WITH TIES`
   - 3.9: phòng trống thực tế
   - 3.11: `NOT EXISTS`
   - 3.16: `LEFT JOIN` giữ phòng 0301
4. **04**: chạy view `V_HOADON` (4.4), sau đó chạy 4.6 doanh thu theo năm. Câu 4.6 dùng lại view nên rất ngắn.
5. **05 → 06**: tạo trigger, rồi chạy 3 lệnh vi phạm để giảng viên thấy thông báo lỗi tiếng Việt do trigger trả về.

## 5. Lỗi thường gặp

| Lỗi | Cách xử lý |
|---|---|
| Không kết nối được / *server was not found* | Kiểm tra lại tên server. Mở `services.msc` và xem dịch vụ **SQL Server (SQLEXPRESS)** đã *Running* chưa, chưa thì bấm *Start*. |
| Lỗi chứng chỉ (*certificate chain… not trusted*) | Sửa kết nối và bật **Trust server certificate**. |
| *Invalid object name …* | Bạn chưa chạy bước trước, hoặc đang đứng ở CSDL `master`. Chạy lại theo thứ tự 01 → 02. |
| *There is already an object named …* | Chạy lại **01** để tạo mới từ đầu. |
| Chữ tiếng Việt bị lỗi font | Các file được lưu dạng UTF-8. Nhìn góc phải dưới VS Code, phải thấy chữ `UTF-8 with BOM`. |
