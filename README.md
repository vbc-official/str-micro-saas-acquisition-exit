# Preparing a Micro-SaaS or Bootstrapped Business for Acquisition (Chuẩn bị doanh nghiệp Micro-SaaS hoặc tự lực sẵn sàng cho thương vụ M&A)

> **Category / Danh mục:** Startup, SaaS & Business Finance | **Repository:** `vbc-official/str-micro-saas-acquisition-exit` | **License:** MIT

- **EN:** Prepares a bootstrapped SaaS or profitable digital business for a clean M&A exit by normalizing Seller's Discretionary Earnings (SDE), auditing transferability, and organizing diligence.
- **VI:** **Chuẩn bị doanh nghiệp Micro-SaaS hoặc tự lực sẵn sàng cho thương vụ M&A** - Hoàn thiện doanh nghiệp SaaS tự lực hoặc kinh doanh số có lãi cho thương vụ thoái vốn M&A sạch sẽ bằng cách chuẩn hóa lợi nhuận SDE, kiểm tra khả năng chuyển giao và sắp xếp hồ sơ thẩm định.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Preparing a Micro-SaaS or Bootstrapped Business for Acquisition** (**Chuẩn bị doanh nghiệp Micro-SaaS hoặc tự lực sẵn sàng cho thương vụ M&A**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Planning an exit of a $100k-$5M ARR bootstrapped SaaS via Acquire.com, FE International, or strategic buyers.
- Increasing valuation multiple 6-12 months ahead of going to market.
- Evaluating inbound acquisition offers and structuring earnouts vs cash at close.

**Sample Prompts (EN / VI):**
- *"Use `str-micro-saas-acquisition-exit` to execute Preparing a Micro-SaaS or Bootstrapped Business for Acquisition for my current project."*
- *"Áp dụng skill `str-micro-saas-acquisition-exit` (Chuẩn bị doanh nghiệp Micro-SaaS hoặc tự lực sẵn sàng cho thương vụ M&A) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Preparing a Micro-SaaS or Bootstrapped Business for Acquisition."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Buyers price bootstrapped businesses on multiples of SDE or EBITDA (typically 3x-6x+ depending on growth, churn, and transferability).
- Eliminate founder dependency by documenting SOPs, automating support, and removing personal-brand lock-in.
- Maintain clean, accrual-reconciled P&Ls with verifiable Stripe/bank trails for at least 12-24 months.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Trailing 24M Financials** | Monthly P&L, bank statements, Stripe/Paddle exports, and tax returns. |
| **Owner Add-Backs List** | Owner salary, one-time legal/rebrand fees, and personal expenses run through the business. |
| **SaaS & Traffic Metrics** | MRR/ARR growth, logo/revenue churn, CAC, traffic sources, and customer concentration. |
| **Tech & Legal Assets** | Codebase repo, domain/DNS, IP assignments, and third-party API dependencies. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Trailing 24M Financials": "<Monthly P&L, bank statements, Stripe/Paddle expo>",
  "Owner Add-Backs List": "<Owner salary, one-time legal/rebrand fees, and p>",
  "SaaS & Traffic Metrics": "<MRR/ARR growth, logo/revenue churn, CAC, traffic>",
  "Tech & Legal Assets": "<Codebase repo, domain/DNS, IP assignments, and t>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Calculate Normalized SDE and EBITDA
  - Start with Net Income and add back documented owner salary, benefits, interest, taxes, depreciation, and true one-time costs.
  - Separate SDE (for < $1M profit owner-operated businesses) from Adjusted EBITDA (after deducting market-rate replacement operator salary).

### Step 2: Audit Transferability and Key-Person Risk
  - Identify any accounts, APIs, social handles, or vendor contracts tied to the founder's personal name or email.
  - Document weekly operations (deployments, support macros, billing) in clean SOPs so a buyer can run it in < 10 hrs/week.

### Step 3: De-Risk Revenue and Tech Diligence
  - Check customer concentration (flag if top customer > 10% or top 5 > 25% of MRR) and traffic concentration (single SEO/ad channel).
  - Verify clean open-source licensing, no hardcoded secrets, and documented contractor IP assignments.

### Step 4: Build Confidential Information Memorandum (CIM)
  - Draft a 5-10 page CIM covering product overview, growth history, unit economics, tech stack, and clear growth levers for the buyer.
  - Set a realistic asking range anchored to recent comparable closed transactions.

### Step 5: Evaluate LOI Structure and Escrow Terms
  - Compare offers on cash-at-close % (target >= 80-90%), seller financing/earnout risk, transition support period, and non-compete scope.
  - Prepare an escrow migration checklist for code, domains, Stripe account, and customer data.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- SDE = Net Income + Owner Compensation + Owner Perks + Interest + Taxes + D&A + Documented One-Time Expenses.
- Adjusted EBITDA = SDE - Market-Rate Replacement GM/Operator Salary.
- Valuation Range = Normalized SDE (or ARR for high-growth SaaS) * Risk-Adjusted Multiple.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Trying to add back ongoing software, contractor, or ad costs as 'one-time' expenses, which buyers reject in Quality of Earnings.
- [!] Listing for sale with messy commingled personal/business bank accounts and no Stripe-to-bank reconciliation.
- [!] Accepting a high headline price where 50% is tied to an unachievable 2-year earnout.

### Verification Checklist
- [ ] 24-month normalized SDE / Adjusted EBITDA schedule with documented add-backs
- [ ] Transferability and operational SOP readiness checklist
- [ ] Confidential Information Memorandum (CIM) outline
- [ ] LOI comparison scorecard (Cash at Close vs Earnout vs Transition Terms)

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/str-micro-saas-acquisition-exit.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\str-micro-saas-acquisition-exit` (Windows) or `~/.gemini/config/plugins/str-micro-saas-acquisition-exit` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/str-micro-saas-acquisition-exit/` into `.agents/skills/str-micro-saas-acquisition-exit` or `.claude/skills/str-micro-saas-acquisition-exit`.

### Repository Layout / Cấu trúc tệp
```text
str-micro-saas-acquisition-exit/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/str-micro-saas-acquisition-exit/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
