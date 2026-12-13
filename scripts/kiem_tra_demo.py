"""Kiểm tra các file database/demo/*.sql trên CSDL trong Docker.

Dùng (cần `docker compose up -d` trước):
    python scripts/kiem_tra_demo.py

Cách làm:
  1. Tạo lại CSDL sạch (docker compose run --rm khoitao), vì demo 04 có DELETE.
  2. Cắt mỗi file demo theo GO, chạy từng khối qua docker/sql.sh.
  3. Khối có chú thích "-- Kết quả ...: N dòng" -> so N với "(N rows affected)" đầu tiên của khối.
  4. Số lỗi trigger (Msg 50000) của cả file = số dòng chú thích "=> Lỗi"; lỗi khác -> SAI.
Số mong đợi nằm trong chú thích của file demo, không ghi cứng ở đây.
"""
import re
import subprocess
import sys
from pathlib import Path

GOC = Path(__file__).resolve().parent.parent
THU_MUC_DEMO = GOC / "database" / "demo"
LENH_SQL = ["docker", "compose", "exec", "-T", "db", "bash", "/docker/sql.sh", "-d", "QL_KHACHSAN"]

RE_GO = re.compile(r"^[ \t]*GO[ \t]*\r?$", re.IGNORECASE | re.MULTILINE)
RE_MONG_DOI = re.compile(r"--[^\n]*Kết quả[^:\n]*:\s*(\d+)\s*dòng")
RE_LOI_MONG_DOI = re.compile(r"--\s*=>\s*Lỗi")
RE_SO_DONG = re.compile(r"\((\d+) rows? affected\)")
RE_LOI = re.compile(r"^Msg (\d+), Level \d+", re.MULTILINE)
LOI_TRIGGER = "50000"   # RAISERROR có chuỗi thông báo
LOI_BO_QUA = {"3609"}   # "The transaction ended in the trigger" - hệ quả của ROLLBACK trong trigger
CHU_CO_DAU = "Thuê xe máy"


def chay(lenh, nhap=None):
    kq = subprocess.run(lenh, cwd=GOC, input=nhap, capture_output=True,
                        encoding="utf-8", errors="replace")
    return kq.returncode, kq.stdout + kq.stderr


def co_cau_lenh(khoi):
    """Khối có câu SQL thật (không chỉ chú thích, dòng trống)."""
    return any(d.strip() and not d.strip().startswith("--") for d in khoi.splitlines())


def kiem_file(tep):
    """Trả về (danh sách lỗi, toàn bộ output)."""
    noi_dung = tep.read_text(encoding="utf-8-sig")
    sai, tat_ca = [], []
    loi_trigger, loi_mong_doi = 0, len(RE_LOI_MONG_DOI.findall(noi_dung))
    for i, khoi in enumerate(RE_GO.split(noi_dung), 1):
        if not co_cau_lenh(khoi):
            continue
        _, ra = chay(LENH_SQL, khoi)
        tat_ca.append(ra)
        for ma in RE_LOI.findall(ra):
            if ma == LOI_TRIGGER:
                loi_trigger += 1
            elif ma not in LOI_BO_QUA:
                sai.append(f"khối {i}: lỗi Msg {ma}: {ra.strip()[:200]}")
        mong_doi = RE_MONG_DOI.search(khoi)
        if mong_doi:
            so_dong = RE_SO_DONG.search(ra)
            thuc_te = so_dong.group(1) if so_dong else "không có"
            if thuc_te != mong_doi.group(1):
                sai.append(f"khối {i}: báo cáo {mong_doi.group(1)} dòng, chạy ra {thuc_te}")
    if loi_trigger != loi_mong_doi:
        sai.append(f"lỗi trigger: mong đợi {loi_mong_doi}, chạy ra {loi_trigger}")
    return sai, "\n".join(tat_ca)


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    print("Tạo lại CSDL sạch...")
    ma, ra = chay(["docker", "compose", "run", "--rm", "khoitao"])
    if ma != 0 or "KHOI TAO XONG" not in ra:
        print(ra)
        print("SAI: khởi tạo CSDL không xong")
        return 1

    co_sai, output_tat_ca = False, []
    for tep in sorted(THU_MUC_DEMO.glob("*.sql")):
        sai, ra = kiem_file(tep)
        output_tat_ca.append(ra)
        print(f"{'ĐẠT' if not sai else 'SAI'}  {tep.name}")
        for dong in sai:
            print(f"      - {dong}")
        co_sai |= bool(sai)

    dung_dau = CHU_CO_DAU in "\n".join(output_tat_ca)
    print(f"{'ĐẠT' if dung_dau else 'SAI'}  tiếng Việt đúng dấu ('{CHU_CO_DAU}')")
    co_sai |= not dung_dau
    return 1 if co_sai else 0


if __name__ == "__main__":
    sys.exit(main())
