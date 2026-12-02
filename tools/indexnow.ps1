# IndexNow 单条推送脚本（Bing / Yandex / Seznam / Naver）
# 用法：
#   pwsh -File tools\indexnow.ps1                 # 推送 sitemap 里的全部 URL
#   pwsh -File tools\indexnow.ps1 -Path guides/coordinate-precision/
#   pwsh -File tools\indexnow.ps1 -All            # 推送 sitemap + 子页面（含 /guides/）
param(
  [string[]]$Path,
  [switch]$All,
  [string]$Site = "https://eudr-geojson-studio.pages.dev"
)

$ErrorActionPreference = "Stop"
$Key = "a45a1382d3294b67a2adf1cc37235a36"
$KeyLocation = "$Site/$Key.txt"
$Host_ = ([uri]$Site).Host

function Send-One([string]$u) {
  $body = @{ host = $Host_; key = $Key; keyLocation = $KeyLocation; urlList = @($u) } | ConvertTo-Json -Compress
  try {
    $r = Invoke-WebRequest -Uri "https://api.indexnow.org/indexnow" -Method Post -Body $body `
         -ContentType "application/json; charset=utf-8" -TimeoutSec 30 -UseBasicParsing
    "OK   {0}  ({1})" -f $u, $r.StatusCode
  } catch {
    $code = if ($_.Exception.Response) { [int]$_.Exception.Response.StatusCode } else { 0 }
    "FAIL {0}  ({1}) {2}" -f $u, $code, $_.Exception.Message
  }
  Start-Sleep -Milliseconds 800   # 单条推送，留间隔，避免被判定为批量提交
}

# 1) 指定路径
$urls = @()
if ($Path) { $urls += $Path | ForEach-Object { ($Site.TrimEnd('/') + '/' + $_.TrimStart('/')) } }

# 2) 默认读 sitemap
if (-not $urls -or $All) {
  $sm = Invoke-WebRequest -Uri "$Site/sitemap.xml" -UseBasicParsing -TimeoutSec 30
  $urls += ([regex]::Matches($sm.Content, '<loc>(.*?)</loc>') | ForEach-Object { $_.Groups[1].Value })
}
if ($All) { $urls += "$Site/guides/" }

$urls = $urls | Select-Object -Unique
"待推送 {0} 条：" -f $urls.Count
$urls | ForEach-Object { Send-One $_ }
