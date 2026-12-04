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
& $ruby (Join-Path $PSScriptRoot 'preview.rb') serve --force_polling --host 127.0.0.1 @args
exit $LASTEXITCODE
