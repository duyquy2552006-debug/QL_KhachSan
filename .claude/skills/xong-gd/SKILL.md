---
name: xong-gd
description: Kết thúc một giai đoạn (GĐ) của dự án QL Khách sạn - kiểm tra, commit, push, chờ GitHub Actions, cập nhật KE_HOACH.md. Dùng khi người dùng gõ /xong-gd hoặc khi đã làm xong các việc của một GĐ.
---

# Kết thúc giai đoạn

Làm lần lượt; bước nào lỗi thì dừng, báo người dùng (tiếng Việt, ngắn).

1. **Kiểm tra ở máy**: `docker info` chạy được → `python scripts/kiem_tra_demo.py` phải ra toàn ĐẠT (mã thoát 0).
   Docker chưa bật → nhắc người dùng mở Docker Desktop, không bỏ qua bước này.
2. **Commit + push**: `git status --short` (không được có `.env`) → commit tiếng Việt bằng `git commit -F -` (dòng tóm tắt "GĐx: …" + gạch đầu dòng) → `git push origin main`.
3. **GitHub Actions**: nếu commit có đổi `database/ docker/ scripts/ docker-compose.yml` → `gh run list -L 1` lấy id → `gh run watch <id> --exit-status`. Đỏ → `gh run view <id> --log-failed`, sửa, quay lại bước 1.
4. **KE_HOACH.md**: ghi GĐ vừa xong là "CHỜ BẠN XÁC NHẬN", cập nhật "Tiếp theo", thêm ghi chú kỹ thuật mới học được. Việc đã được người dùng xác nhận thì xóa. Commit + push thay đổi này.
5. **Báo người dùng**: đã làm gì, kết quả kiểm tra (số ĐẠT, GitHub xanh), người dùng cần thử gì (lệnh có đường dẫn đầy đủ), nhắc `/clear` trước GĐ sau.
