# Creates the SolarOps solution and Phase 1 project structure. (Windows)
# Run once from the repo root, after installing the .NET 10 SDK:
#     .\bootstrap.ps1

$ErrorActionPreference = "Stop"

Write-Host "==> Checking SDK" -ForegroundColor Cyan
dotnet --version
if (-not (dotnet --list-sdks | Select-String '^10\.')) {
    Write-Host "!! No .NET 10 SDK found. Install from https://dotnet.microsoft.com/download" -ForegroundColor Red
    Write-Host "   global.json pins 10.0.100 (rollForward=latestFeature)." -ForegroundColor Red
    Write-Host "   If your patch differs, run: dotnet new globaljson --force" -ForegroundColor Red
    exit 1
}

Write-Host "==> Creating solution" -ForegroundColor Cyan
dotnet new sln --name SolarOps

Write-Host "==> Phase 1 projects" -ForegroundColor Cyan
dotnet new webapi   -o src/SolarOps.Monitoring          --name SolarOps.Monitoring
dotnet new classlib -o src/SolarOps.Contracts           --name SolarOps.Contracts
dotnet new xunit    -o tests/SolarOps.Monitoring.UnitTests        --name SolarOps.Monitoring.UnitTests
dotnet new xunit    -o tests/SolarOps.Monitoring.IntegrationTests --name SolarOps.Monitoring.IntegrationTests

Write-Host "==> Adding to solution" -ForegroundColor Cyan
dotnet sln add src/SolarOps.Monitoring/SolarOps.Monitoring.csproj
dotnet sln add src/SolarOps.Contracts/SolarOps.Contracts.csproj
dotnet sln add tests/SolarOps.Monitoring.UnitTests/SolarOps.Monitoring.UnitTests.csproj
dotnet sln add tests/SolarOps.Monitoring.IntegrationTests/SolarOps.Monitoring.IntegrationTests.csproj

Write-Host "==> Project references" -ForegroundColor Cyan
dotnet add src/SolarOps.Monitoring reference src/SolarOps.Contracts
dotnet add tests/SolarOps.Monitoring.UnitTests        reference src/SolarOps.Monitoring
dotnet add tests/SolarOps.Monitoring.IntegrationTests reference src/SolarOps.Monitoring

Write-Host "==> Feature folders" -ForegroundColor Cyan
"Features/Sites","Features/Inverters","Features/Readings","Domain","Infrastructure" |
    ForEach-Object { New-Item -ItemType Directory -Force -Path "src/SolarOps.Monitoring/$_" | Out-Null }

Write-Host "==> Git hooks" -ForegroundColor Cyan
git config core.hooksPath .githooks

Write-Host "==> Verifying it actually builds" -ForegroundColor Cyan
dotnet restore
dotnet build --configuration Release

Write-Host ""
Write-Host "==> Done. Next:" -ForegroundColor Green
Write-Host "    1. git add -A; git commit -m 'chore: scaffold solution and repo conventions'"
Write-Host "    2. Push to GitHub, then apply the ruleset in SETUP.md"
Write-Host "    3. Add packages per week with: dotnet add <project> package <name>"
