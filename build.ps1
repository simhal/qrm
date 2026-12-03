# Build the course guides: Markdown -> HTML (pandoc) -> PDF (headless Chrome)
#
#   .\build.ps1            build HTML and PDF for both guides
#   .\build.ps1 -NoPdf     HTML only
#   .\build.ps1 -Case      re-run case/case.R first (numbers + figures)
#
# Requires: pandoc 3.x, Google Chrome (or Edge), R (only with -Case).

param([switch]$NoPdf, [switch]$Case)

$ErrorActionPreference = 'Stop'
$root   = $PSScriptRoot
$out    = Join-Path $root 'guides'
$assets = Join-Path $out 'assets'
$tmp    = Join-Path $out '_print'
New-Item -ItemType Directory -Force $tmp | Out-Null

$guideArgs   = @('--toc', '--toc-depth=3')
# concept.md: its H1 becomes the title, no TOC, no page break per section
$conceptArgs = @('--shift-heading-level-by=-1', '-M', 'compact=true', '-M', 'author=Dr. Simon Haller')
# concept_overview.md: YAML front matter like the guides, no TOC, one page per block
$overviewArgs = @()
$guides = @(
  @{ Src = 'Guide_1_Quantitative_Risk_Measurement.md'; Name = 'block1_qrm';     Dir = $out;  Extra = $guideArgs },
  @{ Src = 'Guide_2_Hedging_Strategies.md';            Name = 'block2_hedging'; Dir = $out;  Extra = $guideArgs },
  @{ Src = 'concept.md';                               Name = 'concept';        Dir = $root; Extra = $conceptArgs },
  @{ Src = 'concept_overview.md';                      Name = 'concept_overview'; Dir = $root; Extra = $overviewArgs }
)

if ($Case) {
  $rscript = (Get-Command Rscript -ErrorAction SilentlyContinue).Source
  if (-not $rscript) { $rscript = 'C:\Program Files\R\R-4.3.2\bin\Rscript.exe' }
  Push-Location $root
  try { & $rscript 'case/case.R' | Out-File -Encoding utf8 'case/case_output.txt' } finally { Pop-Location }
}

$chrome = @(
  "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1

$common = @(
  '--from=markdown+tex_math_dollars+fenced_divs+pipe_tables',
  '--to=html5', '--standalone', '--embed-resources', '--mathml',
  "--template=$assets\template.html",
  "--css=$assets\style.css",
  "--lua-filter=$assets\guide.lua",
  "--resource-path=$root"
)

Push-Location $root
try {
  foreach ($g in $guides) {
    $extra = $g.Extra
    $html = Join-Path $g.Dir "$($g.Name).html"
    & pandoc $g.Src @common @extra -o $html
    if ($LASTEXITCODE) { throw "pandoc failed for $($g.Src)" }
    Write-Host "HTML  $html"

    if (-not $NoPdf) {
      if (-not $chrome) { throw 'Chrome/Edge not found - use -NoPdf' }
      $printHtml = Join-Path $tmp "$($g.Name).html"
      & pandoc $g.Src @common @extra -M print=true -o $printHtml
      if ($LASTEXITCODE) { throw "pandoc (print) failed for $($g.Src)" }
      $pdf = Join-Path $g.Dir "$($g.Name).pdf"
      $chromeProfile = Join-Path $tmp 'chrome-profile'
      $uri = ([System.Uri]$printHtml).AbsoluteUri
      $chromeArgs = @('--headless=new', '--disable-gpu', '--no-pdf-header-footer', '--no-first-run',
                "--user-data-dir=$chromeProfile", "--print-to-pdf=$pdf", $uri)
      $before = if (Test-Path $pdf) { (Get-Item $pdf).LastWriteTime } else { [datetime]::MinValue }
      Start-Process -FilePath $chrome -ArgumentList $chromeArgs -Wait -NoNewWindow
      if (-not (Test-Path $pdf) -or (Get-Item $pdf).LastWriteTime -le $before) {
        Write-Warning "PDF not updated: $pdf (is it open in a PDF viewer?)"; continue
      }
      Write-Host "PDF   $pdf"
    }
  }
} finally { Pop-Location }
