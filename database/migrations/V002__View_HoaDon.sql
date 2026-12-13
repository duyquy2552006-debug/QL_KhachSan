-- ====================================================================
-- V002 - Khung nhìn hóa đơn check-out V_HOADON - mục 4.4 báo cáo
-- Nguồn: 04_Cau4_KhungNhin_ThongKe.sql dòng 14-37 (giữ nguyên văn).
-- ====================================================================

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
