param(
  [string]$Out = 'index.html'
)
$root = Split-Path -Parent $PSScriptRoot
$tplPath = Join-Path $root 'src\generic_tpl.html'
$dictPath = Join-Path $root 'src\gen_dict.json'
if (-not (Test-Path -LiteralPath $tplPath) -or -not (Test-Path -LiteralPath $dictPath)) {
  Write-Error 'src/generic_tpl.html 或 src/gen_dict.json 不存在'
  exit 1
}
$tpl = [System.IO.File]::ReadAllText($tplPath, [System.Text.Encoding]::UTF8)
$dict = [System.IO.File]::ReadAllText($dictPath, [System.Text.Encoding]::UTF8)
if (-not $tpl.Contains('__DICT_PLACEHOLDER__')) { Write-Error '模板里找不到占位符'; exit 1 }
$outPath = Join-Path $root $Out
[System.IO.File]::WriteAllText($outPath, $tpl.Replace('__DICT_PLACEHOLDER__', $dict), (New-Object System.Text.UTF8Encoding($false)))
Write-Host "built $outPath"
