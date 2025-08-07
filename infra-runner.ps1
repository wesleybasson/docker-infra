param (
  [Parameter(Mandatory = $true)]
  [string[]] $include
)

$composeFiles = @{
  "watchtower" = "./docker/watchtower/docker-compose.yml"
  "portainer" = "./docker/portainer/docker-compose.yml"
  "vaultwarden" = "./docker/vaultwarden/docker-compose.yml"
}

$filesToInclude = $include | ForEach-Object {
  if ($composeFiles.ContainsKey($_)) {
    "-f `"$($composeFiles[$_])`""
  } else {
    Write-Warning "Unknown service: $_"
  }
}

if ($filesToInclude.Count -eq 0) {
  Write-Error "No valid services specified. Exiting."
  exit 1
}

$cmd = "docker compose $($filesToInclude -join ' ') up -d"
Write-Output "Running: $cmd"
Invoke-Expression $cmd