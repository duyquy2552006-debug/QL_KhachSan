# GĐ3 – Kiểm thử tự động trên GitHub Actions + skill `/xong-gd`

## Context
GĐ2 xong và bạn đã đồng ý ("ok sang giai đoạn tiếp theo"). Script kiểm tra `scripts/kiem_tra_demo.py` đã chạy tốt ở máy bạn (6 ĐẠT, bắt được lỗi khi cố ý làm sai). GĐ3: mỗi lần push code SQL lên GitHub thì GitHub **tự bật SQL Server, tạo CSDL, chạy kiểm tra**; sai là báo đỏ. Kèm skill `/xong-gd` để gói các bước kết thúc giai đoạn (đã ghi trong KE_HOACH).
Đã kiểm: `gh` 2.105 đã đăng nhập đúng tài khoản; repo chưa có `.github/`; Docker Compose v5.8.

## Tiền và giới hạn
Repo riêng tư, tài khoản miễn phí: 2.000 phút Actions/tháng. Mỗi lần chạy ước 2–4 phút (chủ yếu tải image SQL Server). Mặc định hạn mức chi tiêu = 0 đ → hết phút thì chỉ dừng chạy, **không tính tiền**. Chỉ chạy khi đổi file liên quan (lọc đường dẫn) để tiết kiệm phút.

## Việc làm
| File | Nội dung |
|---|---|
| `.github/workflows/kiem_tra.yml` (mới) | Chạy khi: push lên `main` hoặc pull request có đổi `database/**`, `docker/**`, `scripts/**`, `docker-compose.yml`, chính file workflow; hoặc bấm tay (workflow_dispatch). Máy `ubuntu-latest`, giới hạn 15 phút. Các bước: checkout → tạo `.env` mật khẩu ngẫu nhiên (`openssl rand`, không cần secret vì CSDL dùng xong bỏ) → `docker compose up -d` → `docker compose wait khoitao` → `python3 scripts/kiem_tra_demo.py` → nếu lỗi: in `docker compose logs`. **Dùng lại nguyên script đang có, không viết lại logic kiểm tra.** |
| `.claude/skills/xong-gd/SKILL.md` (mới) | Gọi `/xong-gd` khi xong 1 GĐ: (1) Docker chạy → `kiem_tra_demo.py` phải ĐẠT; (2) `git status`, commit tiếng Việt, push; (3) đã có workflow → `gh run watch` chờ GitHub báo xanh; (4) cập nhật `KE_HOACH.md`; (5) báo bạn thử + nhắc `/clear`. Ngắn, chỉ là danh sách bước. |
| `CLAUDE.md` | Bước 3–4 của "Quy trình mỗi GĐ" thay bằng "chạy `/xong-gd`" (một chỗ ghi quy trình, không lặp). |
| `README.md` | Đánh dấu GĐ3; thêm mục ngắn "Gửi sang máy khác" (lệnh `git archive` tạo file zip + 3 bước chạy ở máy kia, như đã hướng dẫn bạn); nói GitHub tự kiểm tra mỗi lần push, xem ở tab *Actions*. |
| `KE_HOACH.md` | Xóa mục GĐ2 (bạn đã xác nhận) và GĐ3; "Tiếp theo" = demo link db<>fiddle (vẫn CHỜ DUYỆT). |
| `docs/plans/GD3_KiemThuTuDong.md` | Chép kế hoạch này. |

Không sửa `database/`, `docker/`, `scripts/` (đã chạy tốt).

## Kiểm chứng
1. Trước khi push: `python scripts/kiem_tra_demo.py` ở máy vẫn ĐẠT (dựa trên Docker đang chạy).
2. Commit + push → `gh run watch` → lần chạy trên GitHub **xanh**, log có 6 dòng ĐẠT; ghi lại số phút đã dùng.
3. Bạn mở GitHub → tab *Actions* xem thấy dấu ✓.
4. Thử `/xong-gd` có hiện trong danh sách lệnh (gõ `/xo` thấy gợi ý).
(Trường hợp sai → đỏ: script đã thử ở máy bằng file cố ý sai, mã thoát ≠0 → bước Actions tự đỏ; không push code hỏng lên để thử, tránh tốn phút.)

---
Qua các lượt soát: đã bỏ dùng GitHub secret (mật khẩu ngẫu nhiên mỗi lần là đủ, CSDL bỏ sau khi chạy); thêm lọc đường dẫn + giới hạn 15 phút để tiết kiệm phút miễn phí; dùng `python3` (runner Ubuntu) và `docker compose wait` thay vì `--wait` (khoitao thoát sau khi chạy, `--wait` dễ báo lỗi); skill chỉ trỏ tới quy trình, CLAUDE.md trỏ về skill để không ghi 2 nơi; bỏ ý tự tạo zip trên Actions (bạn tải về vẫn phải đăng nhập GitHub, `git archive` ở máy là đủ).
