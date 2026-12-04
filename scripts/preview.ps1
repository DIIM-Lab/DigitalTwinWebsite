param([switch]$NoBrowser)
$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')
$runtime = Join-Path (Get-Location) '.ruby-preview/rubyinstaller-3.2.11-1-x64'
$ruby = Join-Path $runtime 'bin/ruby.exe'
if (-not (Test-Path $ruby)) {
  throw 'The project-local Ruby runtime is missing. See the local preview instructions in readme.md.'
}
$env:PATH = "$(Join-Path $runtime 'bin');$env:PATH"
$env:GEM_HOME = Join-Path (Get-Location) '.ruby-preview/gems'
$env:GEM_PATH = $env:GEM_HOME
$env:BUNDLE_PATH = $env:GEM_HOME
$env:BUNDLE_FROZEN = 'true'
if (-not $NoBrowser) {
  Start-Job -ScriptBlock {
    for ($i = 0; $i -lt 90; $i++) {
      try {
        $response = Invoke-WebRequest -UseBasicParsing -Uri 'http://127.0.0.1:4000/' -TimeoutSec 1
        if ($response.StatusCode -eq 200) { Start-Process 'http://127.0.0.1:4000/'; break }
      } catch { }
      Start-Sleep -Seconds 1
    }
  } | Out-Null
}
Write-Host 'Starting local preview. Close this window or press Ctrl+C when finished.'
& $ruby (Join-Path $PSScriptRoot 'preview.rb') serve --force_polling --livereload --host 127.0.0.1
exit $LASTEXITCODE
