#!/usr/bin/env python3
"""Python runner and input validator for prj-risk-register-mitigation-plan."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "429",
  "slug": "prj-risk-register-mitigation-plan",
  "title": "Maintaining Proactive Project Risk Registers and Contingency Plans",
  "description": "Creates and maintains structured project risk registers using probability-impact scoring, early warning triggers, preventive mitigations, and pre-authorized contingency plans.",
  "category": "Operations, Projects & Leadership",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Project Scope & Schedule",
      "detail": "Key milestones, critical path items, and external dependencies."
    },
    {
      "field": "Known Vulnerabilities",
      "detail": "Technical debt, single points of failure, vendor SLAs, or staffing gaps."
    },
    {
      "field": "Risk Tolerance",
      "detail": "Sponsor's appetite for schedule slip, budget overrun, or scope trade-offs."
    },
    {
      "field": "Review Cadence",
      "detail": "Weekly or biweekly governance forum where risks are reviewed."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Identify Risks via Pre-Mortem and Dependency Audit",
      "actions": [
        "Run a 30-minute pre-mortem asking leads: 'It is launch day and the project failed - what went wrong?'",
        "Scan external dependencies, regulatory gates, and single-person bottlenecks for hidden risks."
      ]
    },
    {
      "stepTitle": "Format Each Risk as Cause-Event-Impact",
      "actions": [
        "Write each entry clearly: 'Because of [Cause], [Risk Event] may occur, resulting in [Schedule/Cost/Quality Impact].'",
        "Filter out current issues and route those to an active Issue Log for immediate resolution."
      ]
    },
    {
      "stepTitle": "Score Probability, Impact, and Exposure",
      "actions": [
        "Rate Probability (1-5) and Impact (1-5) using defined organizational rubric thresholds.",
        "Compute Risk Score = Probability x Impact and classify into Low (1-6), Medium (8-12), High (15-16), or Critical (20-25)."
      ]
    },
    {
      "stepTitle": "Define Mitigations, Triggers, and Contingencies",
      "actions": [
        "For all High/Critical risks, assign a Response Strategy (Avoid, Mitigate, Transfer, or Accept) and a named Risk Owner.",
        "Document an objective Early Warning Trigger (e.g., 'Vendor sandbox delayed >5 business days') and a pre-approved Contingency Plan."
      ]
    },
    {
      "stepTitle": "Operate Weekly Risk Triage and Escalation",
      "actions": [
        "Review Top 5 risks weekly, updating residual scores after mitigation actions complete.",
        "Escalate any risk whose Early Warning Trigger fires within 24 hours to the project sponsor."
      ]
    }
  ],
  "rules": [
    "Risk Exposure Formula: Risk Score = Probability (1-5) x Impact (1-5).",
    "Escalation Threshold: any risk with Score >= 15 must have an active mitigation task in the sprint/workplan and appear in weekly leadership reporting.",
    "Pre-Approved Contingency Rule: contingency actions costing >10% budget or >1 week schedule must be pre-authorized by the sponsor."
  ],
  "pitfalls": [
    "Creating a risk register at kickoff and never opening it again until a crisis hits.",
    "Writing vague risks like 'Resource issues' instead of 'Lead data engineer is 50% allocated to legacy support, risking 2-week ETL delay'.",
    "Listing 'Monitor closely' as a mitigation plan instead of concrete preventive actions."
  ],
  "checklist": [
    "Populated Risk Register table with ID, Cause-Event-Impact statement, P/I scores, Owner, and Status.",
    "Mitigation action items scheduled in the project tracker for all High/Critical risks.",
    "Early Warning Triggers and pre-authorized Contingency Plans for top risks.",
    "Escalation protocol integrated into weekly status reporting."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
