param([switch]$NoBrowser, [string]$Page)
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

# Read the project's own front matter so new project pages appear automatically.
$pages = @(Get-ChildItem -Directory | Where-Object { -not $_.Name.StartsWith('_') } | ForEach-Object {
  $file = Join-Path $_.FullName 'index.md'
  if (Test-Path -LiteralPath $file) {
    $source = [IO.File]::ReadAllText($file)
    if ($source -match '(?ms)\A---\s*\r?\n(.*?)\r?\n---') {
      $frontMatter = $Matches[1]
      $permalinkMatch = [regex]::Match($frontMatter, '(?m)^permalink:\s*["'']?(/[-a-zA-Z0-9_/]+)["'']?\s*$')
      $titleMatch = [regex]::Match($frontMatter, '(?m)^title:\s*["'']?(.+?)["'']?\s*$')
      if ($permalinkMatch.Success) {
        $title = if ($titleMatch.Success) { $titleMatch.Groups[1].Value.Trim('"', "'") } else { $_.Name }
        [pscustomobject]@{ File = $file; Path = $permalinkMatch.Groups[1].Value; Title = $title }
      }
    }
  }
})
$path = '/'
if ($Page) {
  $selectedFile = (Resolve-Path -LiteralPath $Page).Path
  $selected = $pages | Where-Object { $_.File -eq $selectedFile } | Select-Object -First 1
  if (-not $selected) { throw 'Drop a project index.md file onto the preview launcher.' }
  $path = $selected.Path
} elseif (-not $NoBrowser) {
  Write-Host 'Choose a complete page to preview:'
  Write-Host '  0. Home page'
  for ($i = 0; $i -lt $pages.Count; $i++) { Write-Host "  $($i + 1). $($pages[$i].Title)" }
  $choice = Read-Host 'Enter a number (press Enter for the home page)'
  if ($choice) {
    $number = 0
    if (-not [int]::TryParse($choice, [ref]$number) -or $number -lt 0 -or $number -gt $pages.Count) { throw 'Invalid page selection. Run the preview again and choose a listed number.' }
    if ($number -gt 0) { $path = $pages[$number - 1].Path }
  }
}
$url = "http://127.0.0.1:4000$path"
if (-not $NoBrowser) {
  Start-Job -ArgumentList $url -ScriptBlock {
    param($previewUrl)
    for ($i = 0; $i -lt 90; $i++) {
      try {
        $response = Invoke-WebRequest -UseBasicParsing -Uri $previewUrl -TimeoutSec 1
        if ($response.StatusCode -eq 200) { Start-Process $previewUrl; break }
      } catch { }
      Start-Sleep -Seconds 1
    }
  } | Out-Null
}
Write-Host "Starting local preview: $url"
Write-Host 'Close this window or press Ctrl+C when finished.'
& $ruby (Join-Path $PSScriptRoot 'preview.rb') serve --force_polling --livereload --host 127.0.0.1
exit $LASTEXITCODE
