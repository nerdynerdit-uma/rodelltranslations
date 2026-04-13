$ErrorActionPreference = "Stop"

$port = 5173
$url = "http://127.0.0.1:$port/"

Write-Host "Serving this folder at $url"
Write-Host "Press Ctrl+C to stop."

try {
  Start-Process $url | Out-Null
} catch {
  # ignore if browser can't be opened automatically
}

if (Get-Command python -ErrorAction SilentlyContinue) {
  python -m http.server $port
  exit $LASTEXITCODE
}

if (Get-Command py -ErrorAction SilentlyContinue) {
  py -m http.server $port
  exit $LASTEXITCODE
}

Write-Host "Python not found. Install Python, or use VS Code/Cursor Live Server." -ForegroundColor Yellow
exit 1

