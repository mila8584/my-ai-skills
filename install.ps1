param(
    [ValidateSet("claude", "antigravity", "agents", "all")]
    [string]$Target = "claude",
    [switch]$WithRules,
    [string[]]$Only
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillsSrc = Join-Path $RepoRoot "skills"
$RulesSrc = Join-Path $RepoRoot "rules"

if (-not (Test-Path $SkillsSrc)) {
    throw "找不到 skills 目錄：$SkillsSrc"
}

$Targets = @()
switch ($Target) {
    "claude"      { $Targets += @{ Name = "Claude Code"; Skills = Join-Path $HOME ".claude\skills"; Rule = (Join-Path $HOME ".claude\CLAUDE.md"); RuleSrc = (Join-Path $RulesSrc "CLAUDE.md") } }
    "antigravity" { $Targets += @{ Name = "Antigravity / Gemini"; Skills = Join-Path $HOME ".gemini\config\skills"; Rule = (Join-Path $HOME ".gemini\config\AGENTS.md"); RuleSrc = (Join-Path $RulesSrc "AGENTS.md") } }
    "agents"      { $Targets += @{ Name = "Generic Agents (~/.agents)"; Skills = Join-Path $HOME ".agents\skills"; Rule = (Join-Path $HOME ".agents\AGENTS.md"); RuleSrc = (Join-Path $RulesSrc "AGENTS.md") } }
    "all" {
        $Targets += @{ Name = "Claude Code"; Skills = Join-Path $HOME ".claude\skills"; Rule = (Join-Path $HOME ".claude\CLAUDE.md"); RuleSrc = (Join-Path $RulesSrc "CLAUDE.md") }
        $Targets += @{ Name = "Antigravity / Gemini"; Skills = Join-Path $HOME ".gemini\config\skills"; Rule = (Join-Path $HOME ".gemini\config\AGENTS.md"); RuleSrc = (Join-Path $RulesSrc "AGENTS.md") }
        $Targets += @{ Name = "Generic Agents (~/.agents)"; Skills = Join-Path $HOME ".agents\skills"; Rule = (Join-Path $HOME ".agents\AGENTS.md"); RuleSrc = (Join-Path $RulesSrc "AGENTS.md") }
    }
}

$AllSkills = Get-ChildItem -Path $SkillsSrc -Directory
if ($Only -and $Only.Count -gt 0) {
    $SkillList = $AllSkills | Where-Object { $Only -contains $_.Name }
    if ($SkillList.Count -eq 0) {
        throw "找不到指定的 skill：$($Only -join ', ')"
    }
} else {
    $SkillList = $AllSkills
}

foreach ($t in $Targets) {
    Write-Host "`n==> 安裝至 $($t.Name)：$($t.Skills)" -ForegroundColor Cyan
    New-Item -ItemType Directory -Path $t.Skills -Force | Out-Null

    foreach ($s in $SkillList) {
        $dest = Join-Path $t.Skills $s.Name
        if (Test-Path $dest) {
            Remove-Item -Path $dest -Recurse -Force
        }
        Copy-Item -Path $s.FullName -Destination $dest -Recurse -Force
    }
    Write-Host "    已安裝 $($SkillList.Count) 個 skills。" -ForegroundColor Green

    if ($WithRules) {
        $ruleDir = Split-Path -Parent $t.Rule
        New-Item -ItemType Directory -Path $ruleDir -Force | Out-Null
        if (Test-Path $t.Rule) {
            $backup = "$($t.Rule).bak.$(Get-Date -Format 'yyyyMMddHHmmss')"
            Copy-Item -Path $t.Rule -Destination $backup -Force
            Write-Host "    已備份原本的規則檔至：$backup" -ForegroundColor Yellow
        }
        Copy-Item -Path $t.RuleSrc -Destination $t.Rule -Force
        Write-Host "    已安裝路由規則至：$($t.Rule)" -ForegroundColor Green
    }
}

Write-Host "`n完成！請重新啟動你的 AI 工具讓新 skills 生效。" -ForegroundColor Cyan
