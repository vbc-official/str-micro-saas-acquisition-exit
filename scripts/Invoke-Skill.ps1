<#
.SYNOPSIS
PowerShell runner for standalone skill repository str-micro-saas-acquisition-exit.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/str-micro-saas-acquisition-exit'
)

$ErrorActionPreference = 'Stop'
$SkillId = '395'
$SkillSlug = 'str-micro-saas-acquisition-exit'
$RepoUrl = 'https://github.com/vbc-official/str-micro-saas-acquisition-exit.git'

$RequiredInputs = @(
    @{ Field = 'Trailing 24M Financials'; Detail = 'Monthly P&L, bank statements, Stripe/Paddle exports, and tax returns.' },
    @{ Field = 'Owner Add-Backs List'; Detail = 'Owner salary, one-time legal/rebrand fees, and personal expenses run through the business.' },
    @{ Field = 'SaaS & Traffic Metrics'; Detail = 'MRR/ARR growth, logo/revenue churn, CAC, traffic sources, and customer concentration.' },
    @{ Field = 'Tech & Legal Assets'; Detail = 'Codebase repo, domain/DNS, IP assignments, and third-party API dependencies.' }
)
$Checklist = @(
    '24-month normalized SDE / Adjusted EBITDA schedule with documented add-backs',
    'Transferability and operational SOP readiness checklist',
    'Confidential Information Memorandum (CIM) outline',
    'LOI comparison scorecard (Cash at Close vs Earnout vs Transition Terms)'
)

$WorkflowSteps = @(
    @{ Step = 'Calculate Normalized SDE and EBITDA'; Actions = @('Start with Net Income and add back documented owner salary, benefits, interest, taxes, depreciation, and true one-time costs.', 'Separate SDE (for < $1M profit owner-operated businesses) from Adjusted EBITDA (after deducting market-rate replacement operator salary).') },
    @{ Step = 'Audit Transferability and Key-Person Risk'; Actions = @('Identify any accounts, APIs, social handles, or vendor contracts tied to the founder''s personal name or email.', 'Document weekly operations (deployments, support macros, billing) in clean SOPs so a buyer can run it in < 10 hrs/week.') },
    @{ Step = 'De-Risk Revenue and Tech Diligence'; Actions = @('Check customer concentration (flag if top customer > 10% or top 5 > 25% of MRR) and traffic concentration (single SEO/ad channel).', 'Verify clean open-source licensing, no hardcoded secrets, and documented contractor IP assignments.') },
    @{ Step = 'Build Confidential Information Memorandum (CIM)'; Actions = @('Draft a 5-10 page CIM covering product overview, growth history, unit economics, tech stack, and clear growth levers for the buyer.', 'Set a realistic asking range anchored to recent comparable closed transactions.') },
    @{ Step = 'Evaluate LOI Structure and Escrow Terms'; Actions = @('Compare offers on cash-at-close % (target >= 80-90%), seller financing/earnout risk, transition support period, and non-compete scope.', 'Prepare an escrow migration checklist for code, domains, Stripe account, and customer data.') }
)
$Rules = @(
    'SDE = Net Income + Owner Compensation + Owner Perks + Interest + Taxes + D&A + Documented One-Time Expenses.',
    'Adjusted EBITDA = SDE - Market-Rate Replacement GM/Operator Salary.',
    'Valuation Range = Normalized SDE (or ARR for high-growth SaaS) * Risk-Adjusted Multiple.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Preparing a Micro-SaaS or Bootstrapped Business for Acquisition'
            Category = 'Startup, SaaS & Business Finance'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
