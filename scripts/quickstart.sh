#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="395"
SKILL_SLUG="str-micro-saas-acquisition-exit"
REPO_URL="https://github.com/vbc-official/str-micro-saas-acquisition-exit.git"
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
  printf '  - %s: %s\n' "Trailing 24M Financials" "Monthly P&L, bank statements, Stripe/Paddle exports, and tax returns."
  printf '  - %s: %s\n' "Owner Add-Backs List" "Owner salary, one-time legal/rebrand fees, and personal expenses run through the business."
  printf '  - %s: %s\n' "SaaS & Traffic Metrics" "MRR/ARR growth, logo/revenue churn, CAC, traffic sources, and customer concentration."
  printf '  - %s: %s\n' "Tech & Legal Assets" "Codebase repo, domain/DNS, IP assignments, and third-party API dependencies."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] 24-month normalized SDE / Adjusted EBITDA schedule with documented add-backs"
  printf '%s\n' "2. [ ] Transferability and operational SOP readiness checklist"
  printf '%s\n' "3. [ ] Confidential Information Memorandum (CIM) outline"
  printf '%s\n' "4. [ ] LOI comparison scorecard (Cash at Close vs Earnout vs Transition Terms)"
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
