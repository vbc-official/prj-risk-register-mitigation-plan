# Maintaining Proactive Project Risk Registers and Contingency Plans (Quản lý sổ đăng ký rủi ro dự án và kế hoạch ứng phó chủ động)

> **Category / Danh mục:** Operations, Projects & Leadership | **Repository:** `vbc-official/prj-risk-register-mitigation-plan` | **License:** MIT

- **EN:** Creates and maintains structured project risk registers using probability-impact scoring, early warning triggers, preventive mitigations, and pre-authorized contingency plans.
- **VI:** **Quản lý sổ đăng ký rủi ro dự án và kế hoạch ứng phó chủ động** - Xây dựng và duy trì Risk Register có cấu trúc với điểm xác suất-tác động, tín hiệu cảnh báo sớm, biện pháp phòng ngừa và phương án dự phòng được phê duyệt trước.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Maintaining Proactive Project Risk Registers and Contingency Plans** (**Quản lý sổ đăng ký rủi ro dự án và kế hoạch ứng phó chủ động**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Launching a complex technical, regulatory, or vendor-dependent project where surprises could derail timelines.
- Conducting a pre-mortem workshop before a major release or operational migration.
- Establishing weekly risk governance for leadership visibility without creating alarmist noise.

**Sample Prompts (EN / VI):**
- *"Use `prj-risk-register-mitigation-plan` to execute Maintaining Proactive Project Risk Registers and Contingency Plans for my current project."*
- *"Áp dụng skill `prj-risk-register-mitigation-plan` (Quản lý sổ đăng ký rủi ro dự án và kế hoạch ứng phó chủ động) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Maintaining Proactive Project Risk Registers and Contingency Plans."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Distinguish risks (uncertain future events) from issues (problems already happening today).
- Every high-score risk requires both a Mitigation Plan (reduce probability/impact now) and a Contingency Plan (what we execute if it triggers).
- Assign a single Risk Owner and an objective Early Warning Trigger to every active risk.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Project Scope & Schedule** | Key milestones, critical path items, and external dependencies. |
| **Known Vulnerabilities** | Technical debt, single points of failure, vendor SLAs, or staffing gaps. |
| **Risk Tolerance** | Sponsor's appetite for schedule slip, budget overrun, or scope trade-offs. |
| **Review Cadence** | Weekly or biweekly governance forum where risks are reviewed. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Project Scope & Schedule": "<Key milestones, critical path items, and externa>",
  "Known Vulnerabilities": "<Technical debt, single points of failure, vendor>",
  "Risk Tolerance": "<Sponsor's appetite for schedule slip, budget ove>",
  "Review Cadence": "<Weekly or biweekly governance forum where risks >"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Identify Risks via Pre-Mortem and Dependency Audit
  - Run a 30-minute pre-mortem asking leads: 'It is launch day and the project failed - what went wrong?'
  - Scan external dependencies, regulatory gates, and single-person bottlenecks for hidden risks.

### Step 2: Format Each Risk as Cause-Event-Impact
  - Write each entry clearly: 'Because of [Cause], [Risk Event] may occur, resulting in [Schedule/Cost/Quality Impact].'
  - Filter out current issues and route those to an active Issue Log for immediate resolution.

### Step 3: Score Probability, Impact, and Exposure
  - Rate Probability (1-5) and Impact (1-5) using defined organizational rubric thresholds.
  - Compute Risk Score = Probability x Impact and classify into Low (1-6), Medium (8-12), High (15-16), or Critical (20-25).

### Step 4: Define Mitigations, Triggers, and Contingencies
  - For all High/Critical risks, assign a Response Strategy (Avoid, Mitigate, Transfer, or Accept) and a named Risk Owner.
  - Document an objective Early Warning Trigger (e.g., 'Vendor sandbox delayed >5 business days') and a pre-approved Contingency Plan.

### Step 5: Operate Weekly Risk Triage and Escalation
  - Review Top 5 risks weekly, updating residual scores after mitigation actions complete.
  - Escalate any risk whose Early Warning Trigger fires within 24 hours to the project sponsor.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Risk Exposure Formula: Risk Score = Probability (1-5) x Impact (1-5).
- Escalation Threshold: any risk with Score >= 15 must have an active mitigation task in the sprint/workplan and appear in weekly leadership reporting.
- Pre-Approved Contingency Rule: contingency actions costing >10% budget or >1 week schedule must be pre-authorized by the sponsor.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Creating a risk register at kickoff and never opening it again until a crisis hits.
- [!] Writing vague risks like 'Resource issues' instead of 'Lead data engineer is 50% allocated to legacy support, risking 2-week ETL delay'.
- [!] Listing 'Monitor closely' as a mitigation plan instead of concrete preventive actions.

### Verification Checklist
- [ ] Populated Risk Register table with ID, Cause-Event-Impact statement, P/I scores, Owner, and Status.
- [ ] Mitigation action items scheduled in the project tracker for all High/Critical risks.
- [ ] Early Warning Triggers and pre-authorized Contingency Plans for top risks.
- [ ] Escalation protocol integrated into weekly status reporting.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/prj-risk-register-mitigation-plan.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\prj-risk-register-mitigation-plan` (Windows) or `~/.gemini/config/plugins/prj-risk-register-mitigation-plan` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/prj-risk-register-mitigation-plan/` into `.agents/skills/prj-risk-register-mitigation-plan` or `.claude/skills/prj-risk-register-mitigation-plan`.

### Repository Layout / Cấu trúc tệp
```text
prj-risk-register-mitigation-plan/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/prj-risk-register-mitigation-plan/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
