-- ====================================================================
-- DEMO 4.10 - Kiểm tra trigger: các lệnh cố ý vi phạm RBTV
-- Mỗi lệnh INSERT đều PHẢI báo lỗi (chữ đỏ ở tab Messages) - đó là kết quả đúng: trigger đã chặn.
-- Mỗi lệnh được tách bằng GO để chạy cả file vẫn thấy đủ 3 lỗi.
-- (Trigger ROLLBACK sẽ hủy luôn phần còn lại của batch nếu không tách GO.)
-- Nguồn: 05_RBTV_Trigger.sql dòng 181-184, 06_KiemTraTrigger.sql dòng 11-32.
-- ====================================================================

-- Xem 4 trigger vừa tạo
SELECT name AS TRIGGER_NAME, OBJECT_NAME(parent_id) AS TREN_BANG
FROM sys.triggers ORDER BY name;
GO

-- Kiểm tra 1: NV05 thuộc bộ phận Nhà hàng nên không được nhận phòng
INSERT INTO LUUTRU (MALT, MAKH, MAPHONG, MANV, NGAYDEN)
VALUES ('LT99', 'KH07', '0101', 'NV05', '2026-12-11');
-- => Lỗi: Nhân viên nhận phòng phải thuộc bộ phận Lễ tân.
GO

-- Kiểm tra 2: phòng 1002 đang có khách (LT19) nên không bố trí thêm
INSERT INTO LUUTRU (MALT, MAKH, MAPHONG, MANV, NGAYDEN)
VALUES ('LT99', 'KH07', '1002', 'NV02', '2026-12-11');
-- => Lỗi: Phòng đã có khách lưu trú trong thời gian này.
GO

-- Kiểm tra 3: bill ngày 01/12/2026 của LT19 (khách đến 08/12/2026)
INSERT INTO BILL (SOBILL, NGAY, MALT, MANV)
VALUES ('B99', '2026-12-01', 'LT19', 'NV05');
-- => Lỗi: Ngày lập bill phải nằm trong thời gian lưu trú.
GO

-- Kiểm tra lại: dữ liệu không bị thêm vào
SELECT COUNT(*) AS SO_LUUTRU_LT99 FROM LUUTRU WHERE MALT = 'LT99';
SELECT COUNT(*) AS SO_BILL_B99 FROM BILL WHERE SOBILL = 'B99';
GO
