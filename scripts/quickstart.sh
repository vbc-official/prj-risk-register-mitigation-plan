#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="429"
SKILL_SLUG="prj-risk-register-mitigation-plan"
REPO_URL="https://github.com/vbc-official/prj-risk-register-mitigation-plan.git"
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
  printf '  - %s: %s\n' "Project Scope & Schedule" "Key milestones, critical path items, and external dependencies."
  printf '  - %s: %s\n' "Known Vulnerabilities" "Technical debt, single points of failure, vendor SLAs, or staffing gaps."
  printf '  - %s: %s\n' "Risk Tolerance" "Sponsor's appetite for schedule slip, budget overrun, or scope trade-offs."
  printf '  - %s: %s\n' "Review Cadence" "Weekly or biweekly governance forum where risks are reviewed."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Populated Risk Register table with ID, Cause-Event-Impact statement, P/I scores, Owner, and Status."
  printf '%s\n' "2. [ ] Mitigation action items scheduled in the project tracker for all High/Critical risks."
  printf '%s\n' "3. [ ] Early Warning Triggers and pre-authorized Contingency Plans for top risks."
  printf '%s\n' "4. [ ] Escalation protocol integrated into weekly status reporting."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Identify Risks via Pre-Mortem and Dependency Audit"
  printf '   - %s\n' "Run a 30-minute pre-mortem asking leads: 'It is launch day and the project failed - what went wrong?'"
  printf '   - %s\n' "Scan external dependencies, regulatory gates, and single-person bottlenecks for hidden risks."
  printf '%s\n' "2. Format Each Risk as Cause-Event-Impact"
  printf '   - %s\n' "Write each entry clearly: 'Because of [Cause], [Risk Event] may occur, resulting in [Schedule/Cost/Quality Impact].'"
  printf '   - %s\n' "Filter out current issues and route those to an active Issue Log for immediate resolution."
  printf '%s\n' "3. Score Probability, Impact, and Exposure"
  printf '   - %s\n' "Rate Probability (1-5) and Impact (1-5) using defined organizational rubric thresholds."
  printf '   - %s\n' "Compute Risk Score = Probability x Impact and classify into Low (1-6), Medium (8-12), High (15-16), or Critical (20-25)."
  printf '%s\n' "4. Define Mitigations, Triggers, and Contingencies"
  printf '   - %s\n' "For all High/Critical risks, assign a Response Strategy (Avoid, Mitigate, Transfer, or Accept) and a named Risk Owner."
  printf '   - %s\n' "Document an objective Early Warning Trigger (e.g., 'Vendor sandbox delayed >5 business days') and a pre-approved Contingency Plan."
  printf '%s\n' "5. Operate Weekly Risk Triage and Escalation"
  printf '   - %s\n' "Review Top 5 risks weekly, updating residual scores after mitigation actions complete."
  printf '   - %s\n' "Escalate any risk whose Early Warning Trigger fires within 24 hours to the project sponsor."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Risk Exposure Formula: Risk Score = Probability (1-5) x Impact (1-5)."
  printf '  * %s\n' "Escalation Threshold: any risk with Score >= 15 must have an active mitigation task in the sprint/workplan and appear in weekly leadership reporting."
  printf '  * %s\n' "Pre-Approved Contingency Rule: contingency actions costing >10% budget or >1 week schedule must be pre-authorized by the sponsor."
    ;;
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
