-- ====================================================================
-- BƯỚC 5 - Cài đặt RBTV liên bộ, liên quan hệ bằng trigger (mục 4.10 báo cáo)
-- RB1 - RB13 đã nằm sẵn trong lệnh CREATE TABLE ở bước 1 (PRIMARY KEY, FOREIGN KEY, CHECK, UNIQUE).
-- File này tạo 4 trigger cho RB14 - RB18. Chạy cả file: Ctrl+Shift+E.
-- ====================================================================

USE QL_KHACHSAN;
GO

-- Thêm cho demo: xóa trigger cũ (nếu có) để chạy lại file không bị lỗi
DROP TRIGGER IF EXISTS trg_LUUTRU_KiemTra;
DROP TRIGGER IF EXISTS trg_HOADON_KiemTra;
DROP TRIGGER IF EXISTS trg_BILL_KiemTra;
DROP TRIGGER IF EXISTS trg_SUDUNGDV_KiemTra;
GO

CREATE TRIGGER trg_LUUTRU_KiemTra
ON LUUTRU
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- RB15: Nhân viên nhận phòng phải thuộc bộ phận Lễ tân
    IF EXISTS (SELECT 1
               FROM inserted i
               JOIN NHANVIEN nv ON i.MANV = nv.MANV
               WHERE nv.BOPHAN <> N'Lễ tân')
    BEGIN
        RAISERROR (N'Nhân viên nhận phòng phải thuộc bộ phận Lễ tân.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;

    -- RB14: Một phòng không có hai lượt lưu trú trùng thời gian
    IF EXISTS (SELECT 1
               FROM inserted i
               JOIN LUUTRU lt ON lt.MAPHONG = i.MAPHONG
                             AND lt.MALT <> i.MALT
               WHERE i.NGAYDEN < ISNULL(lt.NGAYDI, '9999-12-31')
                 AND lt.NGAYDEN < ISNULL(i.NGAYDI, '9999-12-31'))
    BEGIN
        RAISERROR (N'Phòng đã có khách lưu trú trong thời gian này.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;

    -- RB18: Không bố trí khách vào phòng đang bảo trì
    IF EXISTS (SELECT 1
               FROM inserted i
               JOIN PHONG p ON p.MAPHONG = i.MAPHONG
               WHERE i.NGAYDI IS NULL AND p.TRANGTHAI = N'Bảo trì')
    BEGIN
        RAISERROR (N'Không thể bố trí khách vào phòng đang bảo trì.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;

    -- RB16: Bill, dịch vụ đã ghi phải nằm trong thời gian lưu trú
    IF EXISTS (SELECT 1 FROM inserted i JOIN BILL b ON b.MALT = i.MALT
               WHERE b.NGAY < i.NGAYDEN
                  OR (i.NGAYDI IS NOT NULL AND b.NGAY > i.NGAYDI))
       OR EXISTS (SELECT 1 FROM inserted i JOIN SUDUNGDV s ON s.MALT = i.MALT
                  WHERE s.NGAYSD < i.NGAYDEN
                     OR (i.NGAYDI IS NOT NULL AND s.NGAYSD > i.NGAYDI))
    BEGIN
        RAISERROR (N'Đã có giao dịch nằm ngoài thời gian lưu trú.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;

    -- RB17: Đã lập hóa đơn thì ngày đi phải trùng ngày lập hóa đơn
    IF EXISTS (SELECT 1
               FROM inserted i
               JOIN HOADON hd ON hd.MALT = i.MALT
               WHERE i.NGAYDI IS NULL OR i.NGAYDI <> hd.NGAYLAP)
    BEGIN
        RAISERROR (N'Ngày đi phải trùng ngày lập hóa đơn đã có.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;

    -- RB18: Tự động cập nhật trạng thái các phòng liên quan
    UPDATE p
    SET TRANGTHAI = CASE WHEN EXISTS (SELECT 1 FROM LUUTRU lt
                                      WHERE lt.MAPHONG = p.MAPHONG
                                        AND lt.NGAYDI IS NULL)
                         THEN N'Có khách' ELSE N'Trống' END
    FROM PHONG p
    WHERE p.TRANGTHAI <> N'Bảo trì'
      AND p.MAPHONG IN (SELECT MAPHONG FROM inserted
                        UNION
                        SELECT MAPHONG FROM deleted);
END;
GO

CREATE TRIGGER trg_HOADON_KiemTra
ON HOADON
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- RB15: Nhân viên lập hóa đơn phải thuộc bộ phận Lễ tân
    IF EXISTS (SELECT 1
               FROM inserted i
               JOIN NHANVIEN nv ON i.MANV = nv.MANV
               WHERE nv.BOPHAN <> N'Lễ tân')
    BEGIN
        RAISERROR (N'Hóa đơn phải do nhân viên Lễ tân lập.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;

    -- RB17: Chỉ lập hóa đơn khi khách đã trả phòng, ngày lập = ngày đi
    IF EXISTS (SELECT 1
               FROM inserted i
               JOIN LUUTRU lt ON lt.MALT = i.MALT
               WHERE lt.NGAYDI IS NULL OR i.NGAYLAP <> lt.NGAYDI)
    BEGIN
        RAISERROR (N'Ngày lập hóa đơn phải trùng ngày trả phòng.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;
END;
GO

CREATE TRIGGER trg_BILL_KiemTra
ON BILL
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- RB15: Bill nhà hàng phải do nhân viên bộ phận Nhà hàng lập
    IF EXISTS (SELECT 1
               FROM inserted i
               JOIN NHANVIEN nv ON i.MANV = nv.MANV
               WHERE nv.BOPHAN <> N'Nhà hàng')
    BEGIN
        RAISERROR (N'Bill phải do nhân viên Nhà hàng lập.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;

    -- RB16: Ngày lập bill nằm trong thời gian lưu trú
    IF EXISTS (SELECT 1
               FROM inserted i
               JOIN LUUTRU lt ON lt.MALT = i.MALT
               WHERE i.NGAY < lt.NGAYDEN
                  OR (lt.NGAYDI IS NOT NULL AND i.NGAY > lt.NGAYDI))
    BEGIN
        RAISERROR (N'Ngày lập bill phải nằm trong thời gian lưu trú.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;
END;
GO

CREATE TRIGGER trg_SUDUNGDV_KiemTra
ON SUDUNGDV
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- RB16: Ngày sử dụng dịch vụ nằm trong thời gian lưu trú
    IF EXISTS (SELECT 1
               FROM inserted i
               JOIN LUUTRU lt ON lt.MALT = i.MALT
               WHERE i.NGAYSD < lt.NGAYDEN
                  OR (lt.NGAYDI IS NOT NULL AND i.NGAYSD > lt.NGAYDI))
    BEGIN
        RAISERROR (N'Ngày sử dụng DV phải trong thời gian lưu trú.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;
END;
GO

-- Xem 4 trigger vừa tạo
SELECT name AS TRIGGER_NAME, OBJECT_NAME(parent_id) AS TREN_BANG
FROM sys.triggers ORDER BY name;
GO
