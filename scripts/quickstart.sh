#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="045"
SKILL_SLUG="tax-amendment-01khbs-filing"
REPO_URL="https://github.com/vbc-official/tax-amendment-01khbs-filing.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Tờ khai gốc đã nộp" "File XML/PDF tờ khai của kỳ có sai sót và các kỳ tiếp theo (nếu có ảnh hưởng liên hoàn đến chỉ tiêu [43] VAT)."
  printf '  - %s: %s\n' "Nguyên nhân & số liệu đúng" "Hóa đơn bỏ sót, hóa đơn điều chỉnh, chứng từ chi phí bị loại hoặc sai số học cần điều chỉnh."
  printf '  - %s: %s\n' "Tình trạng thanh kiểm tra" "Xác nhận cơ quan thuế đã ban hành Quyết định thanh tra/kiểm tra tại trụ sở cho kỳ thuế đó hay chưa."
  printf '  - %s: %s\n' "Ngày dự kiến nộp tiền" "Ngày thực tế nộp tiền thuế chênh lệch tăng và tiền chậm nộp vào NSNN."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Tờ khai bổ sung (XML/PDF) kèm Mẫu 01/KHBS và Phụ lục 01-1/KHBS."
  printf '%s\n' "2. [ ] Bảng tính chi tiết tiền chậm nộp 0,03%/ngày đến ngày thực nộp."
  printf '%s\n' "3. [ ] Giấy nộp tiền NSNN (thuế gốc tăng thêm + tiền chậm nộp)."
  printf '%s\n' "4. [ ] Bút toán hạch toán điều chỉnh trên sổ kế toán (và cập nhật chỉ tiêu [37]/[38] nếu là VAT)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
