# ==============================================================================
# Bağımsız Oyun Geliştirme Otomasyon Kurulum Scripti (Windows PowerShell)
# Kurulanlar:
#   1. pixelfx (244 hazır pixel-art efekti) -> D:\Game\Tools\pixelfx-main
#   2. /brag (tek komutla tanıtım videosu skill'i) -> Antigravity & Codex
#   3. 5 Tasarım Skill Paketi (canvas-design, emil-design-eng, gsap-skills,
#      threejs-skills, hallmark) -> Antigravity & Codex
# ==============================================================================

$ErrorActionPreference = "Continue"

$toolsDir = "D:\Game\Tools"
$agSkills = Join-Path $env:USERPROFILE ".gemini\config\skills"
$cxSkills = Join-Path $env:USERPROFILE ".codex\skills"

Write-Host "=== 1/4: Klasorler hazirlaniyor ===" -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path $toolsDir, $agSkills, $cxSkills | Out-Null

function Install-SkillDir($srcDir, $skillName) {
    if (Test-Path (Join-Path $srcDir "SKILL.md")) {
        Copy-Item -Path $srcDir -Destination (Join-Path $agSkills $skillName) -Recurse -Force
        Copy-Item -Path $srcDir -Destination (Join-Path $cxSkills $skillName) -Recurse -Force
        Write-Host "  [+] Skill kuruldu: $skillName" -ForegroundColor Green
    }
}

$repos = @(
    @{ name = "pixelfx";          url = "https://github.com/patch-gg/pixelfx/archive/refs/heads/main.zip";          out = $toolsDir },
    @{ name = "brag";             url = "https://github.com/latent-spaces/brag/archive/refs/heads/main.zip";        out = $toolsDir },
    @{ name = "anthropic-skills"; url = "https://github.com/anthropics/skills/archive/refs/heads/main.zip";         out = "$toolsDir\anthropic-skills" },
    @{ name = "emil-skills";      url = "https://github.com/emilkowalski/skills/archive/refs/heads/main.zip";       out = "$toolsDir\emil-skills" },
    @{ name = "gsap-skills";      url = "https://github.com/greensock/gsap-skills/archive/refs/heads/main.zip";     out = $toolsDir },
    @{ name = "threejs-skills";   url = "https://github.com/CloudAI-X/threejs-skills/archive/refs/heads/main.zip";  out = $toolsDir },
    @{ name = "hallmark";         url = "https://github.com/Nutlope/hallmark/archive/refs/heads/main.zip";          out = $toolsDir }
)

Write-Host "=== 2/4: Acik kaynak oyun araclari & skill'ler indiriliyor ===" -ForegroundColor Cyan
foreach ($r in $repos) {
    New-Item -ItemType Directory -Force -Path $r.out | Out-Null
    $zip = Join-Path $r.out "$($r.name).zip"
    Write-Host "  -> Indiriliyor: $($r.name)..." -ForegroundColor Yellow
    curl.exe -sSL $r.url -o $zip
    if (Test-Path $zip) {
        tar -xf $zip -C $r.out 2>$null
        Remove-Item $zip -Force -ErrorAction SilentlyContinue
    }
}

Write-Host "=== 3/4: Skill'ler Antigravity ve Codex klasorlerine kopyalaniyor ===" -ForegroundColor Cyan

# /brag
Install-SkillDir "$toolsDir\brag-main\skills\brag" "brag"

# canvas-design (Anthropic)
Install-SkillDir "$toolsDir\anthropic-skills\skills-main\skills\canvas-design" "canvas-design"

# emil-design-eng ve tum alt skill'ler
Get-ChildItem "$toolsDir\emil-skills" -Recurse -Filter "SKILL.md" -ErrorAction SilentlyContinue | ForEach-Object {
    $d = $_.Directory.FullName
    $n = $_.Directory.Name
    if ($n -notin @("skills-main", "emil-skills")) { Install-SkillDir $d $n }
}

# gsap-skills
Get-ChildItem "$toolsDir\gsap-skills-main" -Recurse -Filter "SKILL.md" -ErrorAction SilentlyContinue | ForEach-Object {
    $d = $_.Directory.FullName
    $n = if ($_.Directory.Name -eq "gsap-skills-main") { "gsap-skills" } else { $_.Directory.Name }
    Install-SkillDir $d $n
}

# threejs-skills
Get-ChildItem "$toolsDir\threejs-skills-main" -Recurse -Filter "SKILL.md" -ErrorAction SilentlyContinue | ForEach-Object {
    $d = $_.Directory.FullName
    $n = if ($_.Directory.Name -eq "threejs-skills-main") { "threejs-skills" } else { $_.Directory.Name }
    Install-SkillDir $d $n
}

# hallmark
Get-ChildItem "$toolsDir\hallmark-main" -Recurse -Filter "SKILL.md" -ErrorAction SilentlyContinue | ForEach-Object {
    $d = $_.Directory.FullName
    $n = if ($_.Directory.Name -eq "hallmark-main") { "hallmark" } else { $_.Directory.Name }
    Install-SkillDir $d $n
}

Write-Host "=== 4/4: Kontrol ===" -ForegroundColor Cyan
Write-Host "  pixelfx klasoru : $toolsDir\pixelfx-main"
Write-Host "  Antigravity dir : $agSkills"
Write-Host "  Codex dir       : $cxSkills"
Write-Host ""
Write-Host "TUM KURULUMLAR TAMAMLANDI! Yeni sohbet actiginda tum skill'ler aktif olacaktir." -ForegroundColor Green
