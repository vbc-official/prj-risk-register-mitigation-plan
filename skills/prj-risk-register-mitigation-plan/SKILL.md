---
name: prj-risk-register-mitigation-plan
description: >-
  Use when: Launching a complex technical, regulatory, or vendor-dependent project where surprises could derail timelines. Creates and maintains structured project risk registers using probability-impact scoring, early warning triggers, preventive mitigations, and pre-authorized contingency plans. Produces: Populated Risk Register table with ID, Cause-Event-Impact statement, P/I scores, Owner, and Status. | Kích hoạt khi cần: Quản lý sổ đăng ký rủi ro dự án và kế hoạch ứng phó chủ động - Xây dựng và duy trì Risk Register có cấu trúc với điểm xác suất-tác động, tín hiệu cảnh báo sớm, biện pháp phòng ngừa và phương án dự phòng được phê duyệt trước..
---

# Maintaining Proactive Project Risk Registers and Contingency Plans (Quản lý sổ đăng ký rủi ro dự án và kế hoạch ứng phó chủ động)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Operations, Projects & Leadership | **Repository:** `vbc-official/prj-risk-register-mitigation-plan`
> **VI Summary:** Xây dựng và duy trì Risk Register có cấu trúc với điểm xác suất-tác động, tín hiệu cảnh báo sớm, biện pháp phòng ngừa và phương án dự phòng được phê duyệt trước.

## 1. When to Use / Khi nào kích hoạt
- Launching a complex technical, regulatory, or vendor-dependent project where surprises could derail timelines.
- Conducting a pre-mortem workshop before a major release or operational migration.
- Establishing weekly risk governance for leadership visibility without creating alarmist noise.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Distinguish risks (uncertain future events) from issues (problems already happening today).
- Every high-score risk requires both a Mitigation Plan (reduce probability/impact now) and a Contingency Plan (what we execute if it triggers).
- Assign a single Risk Owner and an objective Early Warning Trigger to every active risk.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Project Scope & Schedule** | Key milestones, critical path items, and external dependencies. |
| **Known Vulnerabilities** | Technical debt, single points of failure, vendor SLAs, or staffing gaps. |
| **Risk Tolerance** | Sponsor's appetite for schedule slip, budget overrun, or scope trade-offs. |
| **Review Cadence** | Weekly or biweekly governance forum where risks are reviewed. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Risk Exposure Formula: Risk Score = Probability (1-5) x Impact (1-5).
- Escalation Threshold: any risk with Score >= 15 must have an active mitigation task in the sprint/workplan and appear in weekly leadership reporting.
- Pre-Approved Contingency Rule: contingency actions costing >10% budget or >1 week schedule must be pre-authorized by the sponsor.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Creating a risk register at kickoff and never opening it again until a crisis hits.
- [!] Writing vague risks like 'Resource issues' instead of 'Lead data engineer is 50% allocated to legacy support, risking 2-week ETL delay'.
- [!] Listing 'Monitor closely' as a mitigation plan instead of concrete preventive actions.

### Verification Checklist
- [ ] Populated Risk Register table with ID, Cause-Event-Impact statement, P/I scores, Owner, and Status.
- [ ] Mitigation action items scheduled in the project tracker for all High/Critical risks.
- [ ] Early Warning Triggers and pre-authorized Contingency Plans for top risks.
- [ ] Escalation protocol integrated into weekly status reporting.
