-- ====================================================================
-- DEMO 4.1 - Xem danh sách 11 bảng đã tạo
-- Nguồn: 01_TaoCSDL_TaoBang.sql dòng 167-170.
-- ====================================================================

-- Xem danh sách 11 bảng vừa tạo
-- Kết quả trong báo cáo: 11 dòng
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE' ORDER BY TABLE_NAME;
GO
