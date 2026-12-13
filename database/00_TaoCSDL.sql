-- ====================================================================
-- TẠO CSDL QL_KHACHSAN (chỉ chạy ở máy cá nhân / Docker, KHÔNG chạy trên Azure SQL)
-- Xóa CSDL cũ (nếu có) rồi tạo mới với collation tiếng Việt. Nguồn: 01_TaoCSDL_TaoBang.sql dòng 7-17.
-- Sau file này, chạy các file trong migrations/ và seed/ theo thứ tự số phiên bản (xem README).
-- ====================================================================

USE master;   -- thêm cho demo: phải đứng ở master thì mới xóa/tạo lại CSDL được
GO

IF DB_ID(N'QL_KHACHSAN') IS NOT NULL
BEGIN
    ALTER DATABASE QL_KHACHSAN SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE QL_KHACHSAN;
END;
GO
CREATE DATABASE QL_KHACHSAN COLLATE Vietnamese_CI_AS;
GO
