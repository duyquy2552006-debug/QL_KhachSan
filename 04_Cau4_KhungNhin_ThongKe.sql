-- ====================================================================
-- BƯỚC 4 - Khung nhìn hóa đơn và các câu 4.4 đến 4.9
-- 4.6 và 4.7 dùng khung nhìn V_HOADON nên phải chạy 4.4 trước.
-- Chạy cả file (Ctrl+Shift+E) hoặc bôi đen từng câu để demo riêng.
-- ====================================================================

USE QL_KHACHSAN;
GO

-- --------------------------------------------------------------------
-- 4.4 Khung nhìn lập hóa đơn check-out
-- Kết quả trong báo cáo: 18 dòng
-- --------------------------------------------------------------------
DROP VIEW IF EXISTS V_HOADON;   -- thêm cho demo: chạy lại file không bị lỗi trùng tên
GO
CREATE VIEW V_HOADON AS
SELECT hd.SOHD, hd.NGAYLAP, lt.MALT, kh.MAKH, kh.HOTEN, lt.MAPHONG,
       DATEDIFF(DAY, lt.NGAYDEN, lt.NGAYDI)            AS SODEM,
       p.DONGIA * DATEDIFF(DAY, lt.NGAYDEN, lt.NGAYDI) AS TIENPHONG,
       ISNULL(an.TIENAN, 0)                             AS TIENAN,
       ISNULL(dv.TIENDV, 0)                             AS TIENDV,
       p.DONGIA * DATEDIFF(DAY, lt.NGAYDEN, lt.NGAYDI)
         + ISNULL(an.TIENAN, 0) + ISNULL(dv.TIENDV, 0) AS TONGTIEN
FROM HOADON hd
JOIN LUUTRU lt    ON hd.MALT = lt.MALT
JOIN KHACHHANG kh ON lt.MAKH = kh.MAKH
JOIN PHONG p      ON lt.MAPHONG = p.MAPHONG
LEFT JOIN (SELECT b.MALT, SUM(ct.SOLUONG * ma.DONGIA) AS TIENAN
           FROM BILL b
           JOIN CTBILL ct ON b.SOBILL = ct.SOBILL
           JOIN MONAN ma  ON ct.MAMONAN = ma.MAMONAN
           GROUP BY b.MALT) an ON an.MALT = lt.MALT
LEFT JOIN (SELECT sd.MALT, SUM(sd.SOLUONG * d.DONGIA) AS TIENDV
           FROM SUDUNGDV sd
           JOIN DICHVU d ON sd.MADV = d.MADV
           GROUP BY sd.MALT) dv ON dv.MALT = lt.MALT;
GO
SELECT SOHD, HOTEN, MAPHONG, SODEM, TIENPHONG, TIENAN, TIENDV, TONGTIEN
FROM V_HOADON
ORDER BY SOHD;
GO

-- --------------------------------------------------------------------
-- 4.5 Ba món ăn bán chạy nhất
-- Kết quả trong báo cáo: 3 dòng
-- --------------------------------------------------------------------
SELECT TOP 3 WITH TIES ma.MAMONAN, ma.TENMONAN,
       SUM(ct.SOLUONG)             AS TONGSOLUONG,
       SUM(ct.SOLUONG * ma.DONGIA) AS DOANHTHU
FROM MONAN ma
JOIN CTBILL ct ON ma.MAMONAN = ct.MAMONAN
GROUP BY ma.MAMONAN, ma.TENMONAN
ORDER BY TONGSOLUONG DESC;
GO

-- --------------------------------------------------------------------
-- 4.6 Doanh thu khách sạn theo năm
-- Kết quả trong báo cáo: 4 dòng
-- --------------------------------------------------------------------
SELECT YEAR(NGAYLAP)  AS NAM,
       COUNT(SOHD)     AS SOHOADON,
       SUM(TIENPHONG)  AS TIENPHONG,
       SUM(TIENAN)     AS TIENAN,
       SUM(TIENDV)     AS TIENDV,
       SUM(TONGTIEN)   AS TONGDOANHTHU
FROM V_HOADON
GROUP BY YEAR(NGAYLAP)
ORDER BY NAM;
GO

-- --------------------------------------------------------------------
-- 4.7 Khách hàng thân thiết
-- Kết quả trong báo cáo: 7 dòng
-- --------------------------------------------------------------------
SELECT kh.MAKH, kh.HOTEN,
       COUNT(lt.MALT)             AS SOLANLUUTRU,
       ISNULL(SUM(v.TONGTIEN), 0) AS TONGDATHANHTOAN
FROM KHACHHANG kh
JOIN LUUTRU lt       ON kh.MAKH = lt.MAKH
LEFT JOIN V_HOADON v ON v.MALT = lt.MALT
GROUP BY kh.MAKH, kh.HOTEN
HAVING COUNT(lt.MALT) >= 2
ORDER BY SOLANLUUTRU DESC, TONGDATHANHTOAN DESC;
GO

-- --------------------------------------------------------------------
-- 4.8 Xóa các món ăn chưa từng được gọi
-- Kết quả câu xem trước trong báo cáo: 2 dòng
-- --------------------------------------------------------------------
-- LƯU Ý: câu DELETE xóa thật 2 món MA06, MA12. Muốn có lại dữ liệu: chạy lại bước 1 và 2.
-- Xem trước các món sẽ bị xóa
SELECT MAMONAN, TENMONAN
FROM MONAN ma
WHERE NOT EXISTS (SELECT 1 FROM CTBILL ct
                  WHERE ct.MAMONAN = ma.MAMONAN);

DELETE FROM MONAN
WHERE NOT EXISTS (SELECT 1 FROM CTBILL ct
                  WHERE ct.MAMONAN = MONAN.MAMONAN);
GO

-- --------------------------------------------------------------------
-- 4.9 Tình trạng phòng theo từng tầng
-- Kết quả trong báo cáo: 6 dòng
-- --------------------------------------------------------------------
SELECT LEFT(MAPHONG, 2) AS TANG,
       COUNT(*) AS TONGSOPHONG,
       SUM(CASE WHEN TRANGTHAI = N'Trống'    THEN 1 ELSE 0 END) AS PHONGTRONG,
       SUM(CASE WHEN TRANGTHAI = N'Có khách' THEN 1 ELSE 0 END) AS COKHACH,
       SUM(CASE WHEN TRANGTHAI = N'Bảo trì'  THEN 1 ELSE 0 END) AS BAOTRI
FROM PHONG
GROUP BY LEFT(MAPHONG, 2)
ORDER BY TANG;
GO
