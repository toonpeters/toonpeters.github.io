# Serve the site locally at http://localhost:4000/ from a Docker container.
# PowerShell version of serve.sh, for Windows: run `.\serve.ps1`.
Set-Location $PSScriptRoot

# Find the docker command, also when this terminal was opened before Docker was installed
# and so has an outdated PATH.
if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
  $dockerBins = @(
    "$env:LOCALAPPDATA\Programs\DockerDesktop\resources\bin",
    "$env:ProgramFiles\Docker\Docker\resources\bin"
  )
  $found = $dockerBins | Where-Object { Test-Path (Join-Path $_ 'docker.exe') } | Select-Object -First 1
  if (-not $found) {
    Write-Host "docker not found. Is Docker Desktop installed?"
    exit 1
  }
  $env:Path += ";$found"
}

# Docker Desktop must be running for the docker command to work. Start it if it isn't, and wait.
docker info *> $null
if ($LASTEXITCODE -ne 0) {
  $desktopApps = @(
    "$env:LOCALAPPDATA\Programs\DockerDesktop\Docker Desktop.exe",
    "$env:ProgramFiles\Docker\Docker\Docker Desktop.exe"
  )
  $app = $desktopApps | Where-Object { Test-Path $_ } | Select-Object -First 1
  if (-not $app) {
    Write-Host "Docker is not running and Docker Desktop was not found. Start it by hand, then run this again."
    exit 1
  }
  Write-Host "Starting Docker Desktop..."
  Start-Process $app
  $deadline = (Get-Date).AddMinutes(3)
  do {
    Start-Sleep -Seconds 3
    docker info *> $null
  } while ($LASTEXITCODE -ne 0 -and (Get-Date) -lt $deadline)
  if ($LASTEXITCODE -ne 0) {
    Write-Host "Docker Desktop did not start within 3 minutes. Check the Docker Desktop window, then run this again."
    exit 1
  }
  Write-Host "Docker is running."
}

# -it gives ctrl-c and colored output in a normal terminal; fall back to -i when there is none.
$ttyFlags = if ([Console]::IsInputRedirected -or [Console]::IsOutputRedirected) { '-i' } else { '-it' }

docker run --rm $ttyFlags `
  -v "${PSScriptRoot}:/site" -w /site `
  -e BUNDLE_PATH=/site/vendor/bundle `
  -p 4000:4000 `
  ruby:3.3 `
  bash -lc 'bundle install && bundle exec jekyll serve --host 0.0.0.0 --force_polling'
