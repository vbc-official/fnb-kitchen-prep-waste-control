#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="305"
SKILL_SLUG="fnb-kitchen-prep-waste-control"
REPO_URL="https://github.com/vbc-official/fnb-kitchen-prep-waste-control.git"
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
  printf '  - %s: %s\n' "Danh mục nguyên liệu tươi sống" "Các mặt hàng có hao hụt cao như thịt bò, heo, gà, cá nguyên con, tôm, mực, rau củ quả."
  printf '  - %s: %s\n' "Dữ liệu bán hàng theo ngày/tuần" "Sản lượng tiêu thụ bình quân của các món trong 4 tuần gần nhất (tách ngày thường và cuối tuần)."
  printf '  - %s: %s\n' "Quy trình bảo quản hiện tại" "Thời hạn sử dụng nội bộ (Shelf-life) sau khi rã đông hoặc sơ chế, nhiệt độ kho mát/đông."
  printf '  - %s: %s\n' "Lịch sử hủy hàng gần nhất" "Ghi nhận các nguyên nhân hủy hàng hiện có (hỏng, quá hạn, cháy khét, khách trả món)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Biểu mẫu kết quả Yield Test chuẩn cho top 20 nguyên liệu chi phí cao nhất của bếp."
  printf '%s\n' "2. [ ] Bảng định mức PAR Level và Mẫu phiếu sơ chế hằng ngày (Daily Prep Sheet)."
  printf '%s\n' "3. [ ] Biểu mẫu Nhật ký hủy hàng (Waste Log) phân loại theo 4 nhóm nguyên nhân."
  printf '%s\n' "4. [ ] Bộ nhãn dán kiểm soát hạn sử dụng (Day-dot / Shelf-life Labels) và quy định lưu kho FIFO."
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
