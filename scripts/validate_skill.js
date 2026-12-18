#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
