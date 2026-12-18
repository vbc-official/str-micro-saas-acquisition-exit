#!/usr/bin/env python3
"""Python runner and input validator for str-micro-saas-acquisition-exit."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "395",
  "slug": "str-micro-saas-acquisition-exit",
  "title": "Preparing a Micro-SaaS or Bootstrapped Business for Acquisition",
  "description": "Prepares a bootstrapped SaaS or profitable digital business for a clean M&A exit by normalizing Seller's Discretionary Earnings (SDE), auditing transferability, and organizing diligence.",
  "category": "Startup, SaaS & Business Finance",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Trailing 24M Financials",
      "detail": "Monthly P&L, bank statements, Stripe/Paddle exports, and tax returns."
    },
    {
      "field": "Owner Add-Backs List",
      "detail": "Owner salary, one-time legal/rebrand fees, and personal expenses run through the business."
    },
    {
      "field": "SaaS & Traffic Metrics",
      "detail": "MRR/ARR growth, logo/revenue churn, CAC, traffic sources, and customer concentration."
    },
    {
      "field": "Tech & Legal Assets",
      "detail": "Codebase repo, domain/DNS, IP assignments, and third-party API dependencies."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Calculate Normalized SDE and EBITDA",
      "actions": [
        "Start with Net Income and add back documented owner salary, benefits, interest, taxes, depreciation, and true one-time costs.",
        "Separate SDE (for < $1M profit owner-operated businesses) from Adjusted EBITDA (after deducting market-rate replacement operator salary)."
      ]
    },
    {
      "stepTitle": "Audit Transferability and Key-Person Risk",
      "actions": [
        "Identify any accounts, APIs, social handles, or vendor contracts tied to the founder's personal name or email.",
        "Document weekly operations (deployments, support macros, billing) in clean SOPs so a buyer can run it in < 10 hrs/week."
      ]
    },
    {
      "stepTitle": "De-Risk Revenue and Tech Diligence",
      "actions": [
        "Check customer concentration (flag if top customer > 10% or top 5 > 25% of MRR) and traffic concentration (single SEO/ad channel).",
        "Verify clean open-source licensing, no hardcoded secrets, and documented contractor IP assignments."
      ]
    },
    {
      "stepTitle": "Build Confidential Information Memorandum (CIM)",
      "actions": [
        "Draft a 5-10 page CIM covering product overview, growth history, unit economics, tech stack, and clear growth levers for the buyer.",
        "Set a realistic asking range anchored to recent comparable closed transactions."
      ]
    },
    {
      "stepTitle": "Evaluate LOI Structure and Escrow Terms",
      "actions": [
        "Compare offers on cash-at-close % (target >= 80-90%), seller financing/earnout risk, transition support period, and non-compete scope.",
        "Prepare an escrow migration checklist for code, domains, Stripe account, and customer data."
      ]
    }
  ],
  "rules": [
    "SDE = Net Income + Owner Compensation + Owner Perks + Interest + Taxes + D&A + Documented One-Time Expenses.",
    "Adjusted EBITDA = SDE - Market-Rate Replacement GM/Operator Salary.",
    "Valuation Range = Normalized SDE (or ARR for high-growth SaaS) * Risk-Adjusted Multiple."
  ],
  "pitfalls": [
    "Trying to add back ongoing software, contractor, or ad costs as 'one-time' expenses, which buyers reject in Quality of Earnings.",
    "Listing for sale with messy commingled personal/business bank accounts and no Stripe-to-bank reconciliation.",
    "Accepting a high headline price where 50% is tied to an unachievable 2-year earnout."
  ],
  "checklist": [
    "24-month normalized SDE / Adjusted EBITDA schedule with documented add-backs",
    "Transferability and operational SOP readiness checklist",
    "Confidential Information Memorandum (CIM) outline",
    "LOI comparison scorecard (Cash at Close vs Earnout vs Transition Terms)"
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
