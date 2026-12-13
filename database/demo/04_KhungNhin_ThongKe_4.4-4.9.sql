-- ====================================================================
-- DEMO 4.4 - 4.9 - Xem hóa đơn và các câu thống kê
-- View V_HOADON được tạo ở migrations/V002__View_HoaDon.sql.
-- LƯU Ý: câu 4.8 XÓA THẬT 2 món MA06, MA12. Muốn có lại: tạo lại CSDL (xem README).
-- Nguồn: 04_Cau4_KhungNhin_ThongKe.sql dòng 10-13, 38-114.
-- ====================================================================

-- --------------------------------------------------------------------
-- 4.4 Khung nhìn lập hóa đơn check-out
-- Kết quả trong báo cáo: 18 dòng
-- --------------------------------------------------------------------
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
