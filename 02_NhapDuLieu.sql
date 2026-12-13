-- ====================================================================
-- BƯỚC 2 - Nhập dữ liệu mẫu cho 11 bảng (mục 4.2 báo cáo)
-- Chạy cả file: Ctrl+Shift+E. Câu SELECT cuối file in ra số dòng từng bảng.
-- ====================================================================

USE QL_KHACHSAN;
GO

INSERT INTO LOAIPHONG (MALOAI, TENLOAI) VALUES
    ('LP01', N'Phòng đơn'), ('LP02', N'Phòng đôi');

INSERT INTO PHONG (MAPHONG, TENPHONG, DONGIA, TRANGTHAI, MALOAI) VALUES
    ('0101', N'Standard hướng phố', 280000, N'Trống', 'LP01'),
    ('0102', N'Standard hướng phố', 280000, N'Có khách', 'LP01'),
    ('0103', N'Standard hướng vườn', 320000, N'Trống', 'LP01'),
    ('0201', N'Superior hướng phố', 350000, N'Có khách', 'LP01'),
    ('0202', N'Superior hướng phố', 350000, N'Trống', 'LP01'),
    ('0203', N'Superior hướng vườn', 450000, N'Trống', 'LP02'),
    ('0301', N'Deluxe hướng phố', 500000, N'Bảo trì', 'LP02'),
    ('0302', N'Deluxe hướng phố', 480000, N'Trống', 'LP02'),
    ('0501', N'Deluxe hướng biển', 650000, N'Có khách', 'LP02'),
    ('0502', N'Deluxe hướng biển', 650000, N'Trống', 'LP02'),
    ('0801', N'Superior hướng biển', 420000, N'Có khách', 'LP01'),
    ('0802', N'Executive hướng biển', 850000, N'Trống', 'LP02'),
    ('1001', N'Suite hướng biển', 1200000, N'Trống', 'LP02'),
    ('1002', N'Suite hướng biển', 1200000, N'Có khách', 'LP02');

INSERT INTO KHACHHANG (MAKH, HOTEN, SDT, SCCCD) VALUES
    ('KH01', N'Nguyễn Văn An', '0905111222', '048085012345'),
    ('KH02', N'Trần Thị Bích Ngọc', '0905222507', '048190004521'),
    ('KH03', N'Lê Tê', '0914333444', '049078001239'),
    ('KH04', N'Phạm Minh Hoàng', '0935444555', '001088023456'),
    ('KH05', N'Hoàng Thị Mai', '0978555666', '046195007812'),
    ('KH06', N'Võ Quốc Bảo', '0362666777', '079201003344'),
    ('KH07', N'Đặng Thu Hà', '0387777888', '001196009876'),
    ('KH08', N'Bùi Đức Thắng', '0911888999', '051087004567'),
    ('KH09', N'Ngô Thanh Tâm', '0945999000', '048092006789'),
    ('KH10', N'Đỗ Khánh Linh', '0868123456', '079198002468'),
    ('KH11', N'Huỳnh Gia Huy', '0703234567', '049203001357'),
    ('KH12', N'Phan Thị Kim Oanh', '0767345678', '048189005678'),
    ('KH13', N'Trương Công Danh', '0824456789', '052084003210'),
    ('KH14', N'Lý Minh Khôi', '0398567890', '079099001122'),
    ('KH15', N'Mai Anh Tuấn', '0889678901', '048091007890');

INSERT INTO NHANVIEN (MANV, HOTEN, NGAYSINH, GT, BOPHAN) VALUES
    ('NV01', N'Nguyễn Thị Thu Trang', '1995-04-12', N'Nữ', N'Lễ tân'),
    ('NV02', N'Lê Hoàng Nam', '1993-09-03', N'Nam', N'Lễ tân'),
    ('NV03', N'Trần Mỹ Duyên', '1998-01-25', N'Nữ', N'Lễ tân'),
    ('NV04', N'Phạm Quang Vinh', '1990-07-19', N'Nam', N'Lễ tân'),
    ('NV05', N'Võ Thị Hồng', '1992-11-08', N'Nữ', N'Nhà hàng'),
    ('NV06', N'Đinh Văn Tài', '1989-03-15', N'Nam', N'Nhà hàng'),
    ('NV07', N'Hồ Thị Lệ', '1997-06-30', N'Nữ', N'Nhà hàng'),
    ('NV08', N'Nguyễn Đức Phúc', '1996-12-02', N'Nam', N'Nhà hàng'),
    ('NV09', N'Lương Văn Sơn', '1991-08-21', N'Nam', N'Dịch vụ'),
    ('NV10', N'Châu Ngọc Hân', '1999-02-14', N'Nữ', N'Dịch vụ'),
    ('NV11', N'Tạ Minh Trí', '1994-10-10', N'Nam', N'Dịch vụ'),
    ('NV12', N'Kiều Thị Yến', '2000-05-05', N'Nữ', N'Dịch vụ');

INSERT INTO LUUTRU (MALT, MAKH, MAPHONG, MANV, NGAYDEN, NGAYDI) VALUES
    ('LT01', 'KH01', '0201', 'NV01', '2023-10-15', '2023-10-18'),
    ('LT02', 'KH02', '0501', 'NV02', '2023-10-19', '2023-10-21'),
    ('LT03', 'KH03', '0102', 'NV01', '2023-10-18', '2023-10-22'),
    ('LT04', 'KH04', '1002', 'NV03', '2023-10-20', '2023-10-23'),
    ('LT05', 'KH05', '0203', 'NV02', '2023-12-24', '2023-12-27'),
    ('LT06', 'KH06', '0802', 'NV04', '2024-02-08', '2024-02-12'),
    ('LT07', 'KH02', '0202', 'NV01', '2024-04-28', '2024-05-02'),
    ('LT08', 'KH07', '0103', 'NV03', '2024-06-15', '2024-06-18'),
    ('LT09', 'KH08', '0302', 'NV04', '2024-08-30', '2024-09-03'),
    ('LT10', 'KH09', '0101', 'NV02', '2025-01-25', '2025-01-29'),
    ('LT11', 'KH03', '0201', 'NV03', '2025-03-10', '2025-03-12'),
    ('LT12', 'KH10', '0502', 'NV01', '2025-06-20', '2025-06-25'),
    ('LT13', 'KH11', '1001', 'NV04', '2025-07-01', '2025-07-04'),
    ('LT14', 'KH12', '0801', 'NV02', '2025-09-02', '2025-09-05'),
    ('LT15', 'KH13', '0203', 'NV03', '2025-12-30', '2026-01-02'),
    ('LT16', 'KH14', '0302', 'NV01', '2026-04-29', '2026-05-03'),
    ('LT17', 'KH02', '0801', 'NV04', '2026-08-10', '2026-08-14'),
    ('LT18', 'KH15', '0102', 'NV02', '2026-11-20', '2026-11-23'),
    ('LT19', 'KH01', '1002', 'NV01', '2026-12-08', NULL),
    ('LT20', 'KH05', '0102', 'NV02', '2026-12-09', NULL),
    ('LT21', 'KH06', '0201', 'NV03', '2026-12-09', NULL),
    ('LT22', 'KH12', '0501', 'NV04', '2026-12-10', NULL),
    ('LT23', 'KH09', '0801', 'NV01', '2026-12-11', NULL);

INSERT INTO HOADON (SOHD, MALT, MANV, NGAYLAP, HTTT) VALUES
    ('HD01', 'LT01', 'NV02', '2023-10-18', N'Tiền mặt'),
    ('HD02', 'LT02', 'NV01', '2023-10-21', N'Chuyển khoản'),
    ('HD03', 'LT03', 'NV03', '2023-10-22', N'Tiền mặt'),
    ('HD04', 'LT04', 'NV04', '2023-10-23', N'Thẻ'),
    ('HD05', 'LT05', 'NV01', '2023-12-27', N'Chuyển khoản'),
    ('HD06', 'LT06', 'NV02', '2024-02-12', N'Thẻ'),
    ('HD07', 'LT07', 'NV03', '2024-05-02', N'Tiền mặt'),
    ('HD08', 'LT08', 'NV01', '2024-06-18', N'Chuyển khoản'),
    ('HD09', 'LT09', 'NV02', '2024-09-03', N'Tiền mặt'),
    ('HD10', 'LT10', 'NV04', '2025-01-29', N'Chuyển khoản'),
    ('HD11', 'LT11', 'NV01', '2025-03-12', N'Tiền mặt'),
    ('HD12', 'LT12', 'NV03', '2025-06-25', N'Thẻ'),
    ('HD13', 'LT13', 'NV02', '2025-07-04', N'Thẻ'),
    ('HD14', 'LT14', 'NV04', '2025-09-05', N'Chuyển khoản'),
    ('HD15', 'LT15', 'NV01', '2026-01-02', N'Tiền mặt'),
    ('HD16', 'LT16', 'NV02', '2026-05-03', N'Chuyển khoản'),
    ('HD17', 'LT17', 'NV03', '2026-08-14', N'Thẻ'),
    ('HD18', 'LT18', 'NV04', '2026-11-23', N'Tiền mặt');

INSERT INTO MONAN (MAMONAN, TENMONAN, DONGIA) VALUES
    ('MA01', N'Phở bò', 55000),
    ('MA02', N'Mì Quảng gà', 45000),
    ('MA03', N'Bún chả cá', 50000),
    ('MA04', N'Cơm chiên hải sản', 75000),
    ('MA05', N'Bánh xèo', 40000),
    ('MA06', N'Cá kho tộ', 90000),
    ('MA07', N'Gỏi cuốn tôm thịt', 60000),
    ('MA08', N'Lẩu hải sản', 350000),
    ('MA09', N'Mực nướng sa tế', 150000),
    ('MA10', N'Cà phê sữa đá', 25000),
    ('MA11', N'Nước ép cam', 35000),
    ('MA12', N'Sinh tố bơ', 40000);

INSERT INTO BILL (SOBILL, NGAY, MALT, MANV) VALUES
    ('B01', '2023-10-16', 'LT01', 'NV05'),
    ('B02', '2023-10-18', 'LT03', 'NV06'),
    ('B03', '2023-10-19', 'LT02', 'NV05'),
    ('B04', '2023-10-20', 'LT02', 'NV07'),
    ('B05', '2023-10-20', 'LT03', 'NV06'),
    ('B06', '2023-10-20', 'LT03', 'NV08'),
    ('B07', '2023-10-20', 'LT04', 'NV07'),
    ('B08', '2023-10-21', 'LT03', 'NV05'),
    ('B09', '2023-10-22', 'LT04', 'NV06'),
    ('B10', '2023-12-25', 'LT05', 'NV08'),
    ('B11', '2024-02-10', 'LT06', 'NV05'),
    ('B12', '2024-06-16', 'LT08', 'NV07'),
    ('B13', '2025-03-11', 'LT11', 'NV06'),
    ('B14', '2025-06-22', 'LT12', 'NV08'),
    ('B15', '2025-07-02', 'LT13', 'NV05'),
    ('B16', '2025-12-31', 'LT15', 'NV07'),
    ('B17', '2026-08-12', 'LT17', 'NV06'),
    ('B18', '2026-12-09', 'LT19', 'NV05'),
    ('B19', '2026-12-10', 'LT21', 'NV08'),
    ('B20', '2026-12-10', 'LT20', 'NV07');

INSERT INTO CTBILL (SOBILL, MAMONAN, SOLUONG) VALUES
    ('B01', 'MA01', 2), ('B01', 'MA10', 2), ('B02', 'MA02', 1),
    ('B02', 'MA11', 1), ('B03', 'MA04', 2), ('B03', 'MA07', 1),
    ('B04', 'MA08', 1), ('B04', 'MA09', 1), ('B05', 'MA01', 1),
    ('B05', 'MA10', 1), ('B06', 'MA05', 2), ('B06', 'MA07', 1),
    ('B06', 'MA11', 1), ('B07', 'MA03', 2), ('B07', 'MA10', 2),
    ('B08', 'MA02', 1), ('B08', 'MA10', 1), ('B09', 'MA01', 2),
    ('B09', 'MA11', 2), ('B10', 'MA08', 1), ('B10', 'MA04', 1),
    ('B11', 'MA01', 3), ('B11', 'MA10', 3), ('B12', 'MA02', 2),
    ('B12', 'MA05', 1), ('B13', 'MA03', 1), ('B13', 'MA10', 1),
    ('B14', 'MA09', 2), ('B14', 'MA07', 2), ('B15', 'MA01', 2),
    ('B15', 'MA02', 2), ('B16', 'MA08', 1), ('B16', 'MA11', 2),
    ('B17', 'MA04', 1), ('B17', 'MA10', 2), ('B18', 'MA01', 1),
    ('B18', 'MA10', 1), ('B19', 'MA02', 2), ('B19', 'MA11', 1),
    ('B20', 'MA05', 1), ('B20', 'MA03', 1);

INSERT INTO DICHVU (MADV, TENDV, DVT, DONGIA) VALUES
    ('DV01', N'Thuê xe máy', N'Ngày', 150000),
    ('DV02', N'Giặt ủi', N'Kg', 30000),
    ('DV03', N'Đưa đón sân bay', N'Lượt', 200000),
    ('DV04', N'Thuê xe đạp', N'Ngày', 50000),
    ('DV05', N'Massage - Spa', N'Lượt', 350000),
    ('DV06', N'Tour Ngũ Hành Sơn - Hội An', N'Người', 450000),
    ('DV07', N'Karaoke', N'Giờ', 200000),
    ('DV08', N'Xông hơi', N'Lượt', 120000),
    ('DV09', N'Thuê ô tô tự lái', N'Ngày', 900000),
    ('DV10', N'Trông trẻ', N'Giờ', 100000);

INSERT INTO SUDUNGDV (MALT, MADV, NGAYSD, SOLUONG) VALUES
    ('LT02', 'DV03', '2023-10-19', 1),
    ('LT03', 'DV01', '2023-10-19', 2),
    ('LT04', 'DV05', '2023-10-21', 2),
    ('LT04', 'DV06', '2023-10-22', 2),
    ('LT05', 'DV01', '2023-12-25', 2),
    ('LT06', 'DV09', '2024-02-09', 2),
    ('LT06', 'DV02', '2024-02-11', 4),
    ('LT09', 'DV01', '2024-08-31', 3),
    ('LT12', 'DV04', '2025-06-21', 2),
    ('LT12', 'DV07', '2025-06-23', 2),
    ('LT13', 'DV05', '2025-07-02', 1),
    ('LT16', 'DV01', '2026-04-30', 2),
    ('LT17', 'DV03', '2026-08-10', 1),
    ('LT19', 'DV01', '2026-12-09', 2),
    ('LT19', 'DV02', '2026-12-10', 3),
    ('LT21', 'DV03', '2026-12-09', 1);

GO

-- Kiểm tra số dòng từng bảng (khớp Bảng 4.1 trong báo cáo, tổng 183 dòng)
SELECT 'LOAIPHONG' AS BANG, COUNT(*) AS SODONG FROM LOAIPHONG
UNION ALL SELECT 'PHONG', COUNT(*) FROM PHONG
UNION ALL SELECT 'KHACHHANG', COUNT(*) FROM KHACHHANG
UNION ALL SELECT 'NHANVIEN', COUNT(*) FROM NHANVIEN
UNION ALL SELECT 'LUUTRU', COUNT(*) FROM LUUTRU
UNION ALL SELECT 'HOADON', COUNT(*) FROM HOADON
UNION ALL SELECT 'MONAN', COUNT(*) FROM MONAN
UNION ALL SELECT 'BILL', COUNT(*) FROM BILL
UNION ALL SELECT 'CTBILL', COUNT(*) FROM CTBILL
UNION ALL SELECT 'DICHVU', COUNT(*) FROM DICHVU
UNION ALL SELECT 'SUDUNGDV', COUNT(*) FROM SUDUNGDV;
GO
