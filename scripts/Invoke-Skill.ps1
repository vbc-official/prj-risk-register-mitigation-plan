<#
.SYNOPSIS
PowerShell runner for standalone skill repository prj-risk-register-mitigation-plan.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/prj-risk-register-mitigation-plan'
)

$ErrorActionPreference = 'Stop'
$SkillId = '429'
$SkillSlug = 'prj-risk-register-mitigation-plan'
$RepoUrl = 'https://github.com/vbc-official/prj-risk-register-mitigation-plan.git'

$RequiredInputs = @(
    @{ Field = 'Project Scope & Schedule'; Detail = 'Key milestones, critical path items, and external dependencies.' },
    @{ Field = 'Known Vulnerabilities'; Detail = 'Technical debt, single points of failure, vendor SLAs, or staffing gaps.' },
    @{ Field = 'Risk Tolerance'; Detail = 'Sponsor''s appetite for schedule slip, budget overrun, or scope trade-offs.' },
    @{ Field = 'Review Cadence'; Detail = 'Weekly or biweekly governance forum where risks are reviewed.' }
)
$Checklist = @(
    'Populated Risk Register table with ID, Cause-Event-Impact statement, P/I scores, Owner, and Status.',
    'Mitigation action items scheduled in the project tracker for all High/Critical risks.',
    'Early Warning Triggers and pre-authorized Contingency Plans for top risks.',
    'Escalation protocol integrated into weekly status reporting.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Maintaining Proactive Project Risk Registers and Contingency Plans'
            Category = 'Operations, Projects & Leadership'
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
