#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
