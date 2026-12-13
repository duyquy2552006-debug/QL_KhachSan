-- ====================================================================
-- DEMO 4.3 - 16 câu truy vấn cho các yêu cầu ở câu 3
-- Demo từng câu: bôi đen câu cần chạy rồi bấm Ctrl+Shift+E.
-- Dòng 'Kết quả trong báo cáo' dùng để đối chiếu nhanh khi trình bày.
-- Nguồn: 03_TruyVan_Cau3.sql dòng 10-180.
-- ====================================================================

-- --------------------------------------------------------------------
-- Câu 3.1. Phòng trống có giá từ 300 đến 500 nghìn đồng
-- Kết quả trong báo cáo: 4 dòng
-- --------------------------------------------------------------------
SELECT MAPHONG, TENPHONG, DONGIA
FROM PHONG
WHERE TRANGTHAI = N'Trống'
  AND DONGIA BETWEEN 300000 AND 500000;
GO

-- --------------------------------------------------------------------
-- Câu 3.2. Danh sách các phòng đôi
-- Kết quả trong báo cáo: 8 dòng
-- --------------------------------------------------------------------
SELECT p.MAPHONG, p.TENPHONG, p.DONGIA
FROM PHONG p
JOIN LOAIPHONG lp ON p.MALOAI = lp.MALOAI
WHERE lp.TENLOAI = N'Phòng đôi';
GO

-- --------------------------------------------------------------------
-- Câu 3.3. Thống kê phòng đơn, phòng đôi có thể bố trí khách
-- Kết quả trong báo cáo: 2 dòng
-- --------------------------------------------------------------------
SELECT lp.MALOAI, lp.TENLOAI, COUNT(p.MAPHONG) AS SOLUONG
FROM LOAIPHONG lp
JOIN PHONG p ON p.MALOAI = lp.MALOAI
WHERE p.TRANGTHAI = N'Trống'
GROUP BY lp.MALOAI, lp.TENLOAI;
GO

-- --------------------------------------------------------------------
-- Câu 3.4. Khách hàng đang ở trong khách sạn
-- Kết quả trong báo cáo: 5 dòng
-- --------------------------------------------------------------------
SELECT kh.MAKH, kh.HOTEN, kh.SDT, lt.MAPHONG
FROM KHACHHANG kh
JOIN LUUTRU lt ON kh.MAKH = lt.MAKH
WHERE lt.NGAYDI IS NULL;
GO

-- --------------------------------------------------------------------
-- Câu 3.5. Dịch vụ được thuê nhiều nhất
-- Kết quả trong báo cáo: 1 dòng (TENDV = Thuê xe máy, SOLANTHUE = 5)
-- --------------------------------------------------------------------
SELECT TOP 1 WITH TIES dv.TENDV, COUNT(*) AS SOLANTHUE
FROM DICHVU dv
JOIN SUDUNGDV sd ON dv.MADV = sd.MADV
GROUP BY dv.MADV, dv.TENDV
ORDER BY COUNT(*) DESC;
GO

-- --------------------------------------------------------------------
-- Câu 3.6. Danh sách món ăn của khách sạn
-- Kết quả trong báo cáo: 12 dòng
-- --------------------------------------------------------------------
SELECT MAMONAN, TENMONAN, DONGIA
FROM MONAN;
GO

-- --------------------------------------------------------------------
-- Câu 3.7. Tổng tiền phòng thu được từ khách đã thanh toán
-- Kết quả trong báo cáo: 1 dòng (TONGTIENPHONG = 31820000)
-- --------------------------------------------------------------------
SELECT SUM(p.DONGIA * DATEDIFF(DAY, lt.NGAYDEN, lt.NGAYDI))
         AS TONGTIENPHONG
FROM LUUTRU lt
JOIN HOADON hd ON hd.MALT = lt.MALT
JOIN PHONG p   ON p.MAPHONG = lt.MAPHONG;
GO

-- --------------------------------------------------------------------
-- Câu 3.8. Lịch sử lưu trú của khách có SĐT 0905222507
-- Kết quả trong báo cáo: 3 dòng
-- --------------------------------------------------------------------
SELECT lt.NGAYDEN, lt.NGAYDI, lt.MAPHONG
FROM KHACHHANG kh
JOIN LUUTRU lt ON kh.MAKH = lt.MAKH
WHERE kh.SDT = '0905222507'
ORDER BY lt.NGAYDEN;
GO

-- --------------------------------------------------------------------
-- Câu 3.9. Phòng có thể bố trí khách tại thời điểm hiện tại
-- Kết quả trong báo cáo: 8 dòng
-- --------------------------------------------------------------------
SELECT p.MAPHONG, p.TENPHONG, lp.TENLOAI, p.DONGIA
FROM PHONG p
JOIN LOAIPHONG lp ON p.MALOAI = lp.MALOAI
WHERE p.TRANGTHAI <> N'Bảo trì'
  AND p.MAPHONG NOT IN (SELECT MAPHONG
                        FROM LUUTRU
                        WHERE NGAYDI IS NULL);
GO

-- --------------------------------------------------------------------
-- Câu 3.10. Tổng tiền thu được từ nhà hàng
-- Kết quả trong báo cáo: 1 dòng (TONGTIENNHAHANG = 3935000)
-- --------------------------------------------------------------------
SELECT SUM(ct.SOLUONG * ma.DONGIA) AS TONGTIENNHAHANG
FROM CTBILL ct
JOIN MONAN ma ON ct.MAMONAN = ma.MAMONAN;
GO

-- --------------------------------------------------------------------
-- Câu 3.11. Khách đang ở chưa sử dụng dịch vụ
-- Kết quả trong báo cáo: 3 dòng
-- --------------------------------------------------------------------
SELECT kh.MAKH, kh.HOTEN, kh.SDT, lt.MAPHONG
FROM LUUTRU lt
JOIN KHACHHANG kh ON lt.MAKH = kh.MAKH
WHERE lt.NGAYDI IS NULL
  AND NOT EXISTS (SELECT 1
                  FROM SUDUNGDV sd
                  WHERE sd.MALT = lt.MALT);
GO

-- --------------------------------------------------------------------
-- Câu 3.12. Số lượng khách hàng theo loại phòng
-- Kết quả trong báo cáo: 2 dòng
-- --------------------------------------------------------------------
SELECT lp.MALOAI, lp.TENLOAI,
       COUNT(DISTINCT lt.MAKH) AS SOLUONG
FROM LOAIPHONG lp
JOIN PHONG p   ON p.MALOAI = lp.MALOAI
JOIN LUUTRU lt ON lt.MAPHONG = p.MAPHONG
GROUP BY lp.MALOAI, lp.TENLOAI;
GO

-- --------------------------------------------------------------------
-- Câu 3.13. Tổng tiền dịch vụ của khách hàng KH01
-- Kết quả trong báo cáo: 1 dòng (MAKH = KH01, TONGTIENDV = 390000)
-- --------------------------------------------------------------------
SELECT lt.MAKH, SUM(sd.SOLUONG * dv.DONGIA) AS TONGTIENDV
FROM LUUTRU lt
JOIN SUDUNGDV sd ON lt.MALT = sd.MALT
JOIN DICHVU dv   ON sd.MADV = dv.MADV
WHERE lt.MAKH = 'KH01'
GROUP BY lt.MAKH;
GO

-- --------------------------------------------------------------------
-- Câu 3.14. Số lần khách hàng Lê Tê đến ăn tại nhà hàng
-- Kết quả trong báo cáo: 1 dòng (SOLAN = 5)
-- --------------------------------------------------------------------
SELECT COUNT(b.SOBILL) AS SOLAN
FROM KHACHHANG kh
JOIN LUUTRU lt ON kh.MAKH = lt.MAKH
JOIN BILL b    ON lt.MALT = b.MALT
WHERE kh.HOTEN = N'Lê Tê';
GO

-- --------------------------------------------------------------------
-- Câu 3.15. Số lượt khách đến nhà hàng ngày 20/10/2023
-- Kết quả trong báo cáo: 1 dòng (SOLUOT = 4)
-- --------------------------------------------------------------------
SELECT COUNT(SOBILL) AS SOLUOT
FROM BILL
WHERE NGAY = '2023-10-20';
GO

-- --------------------------------------------------------------------
-- Câu 3.16. Số lượt lưu trú tại mỗi phòng
-- Kết quả trong báo cáo: 14 dòng
-- --------------------------------------------------------------------
SELECT p.MAPHONG, p.TENPHONG, COUNT(lt.MALT) AS SOLUOT
FROM PHONG p
LEFT JOIN LUUTRU lt ON p.MAPHONG = lt.MAPHONG
GROUP BY p.MAPHONG, p.TENPHONG
ORDER BY p.MAPHONG;
GO
