#!/usr/bin/env bash
# Creates the SolarOps solution and Phase 1 project structure.
#
# Deliberately uses the real dotnet CLI to generate the solution and projects,
# so nothing depends on a hand-written .sln with invented GUIDs.
#
# Run once, from the repo root, AFTER installing the .NET 10 SDK:
#     bash bootstrap.sh
#
# Windows: run this from Git Bash, or use bootstrap.ps1.

set -euo pipefail

echo "==> Checking SDK"
dotnet --version
if ! dotnet --list-sdks | grep -q '^10\.'; then
  echo "!! No .NET 10 SDK found. Install it first: https://dotnet.microsoft.com/download"
  echo "   Then re-run. (global.json pins 10.0.100 with rollForward=latestFeature;"
  echo "   if your patch differs, run: dotnet new globaljson --force)"
  exit 1
fi

echo "==> Creating solution"
dotnet new sln --name SolarOps

echo "==> Phase 1 projects (Monitoring only — the monolith)"
dotnet new webapi   -o src/SolarOps.Monitoring          --name SolarOps.Monitoring
dotnet new classlib -o src/SolarOps.Contracts           --name SolarOps.Contracts
dotnet new xunit    -o tests/SolarOps.Monitoring.UnitTests        --name SolarOps.Monitoring.UnitTests
dotnet new xunit    -o tests/SolarOps.Monitoring.IntegrationTests --name SolarOps.Monitoring.IntegrationTests

echo "==> Adding to solution"
dotnet sln add src/SolarOps.Monitoring/SolarOps.Monitoring.csproj
dotnet sln add src/SolarOps.Contracts/SolarOps.Contracts.csproj
dotnet sln add tests/SolarOps.Monitoring.UnitTests/SolarOps.Monitoring.UnitTests.csproj
dotnet sln add tests/SolarOps.Monitoring.IntegrationTests/SolarOps.Monitoring.IntegrationTests.csproj

echo "==> Project references"
dotnet add src/SolarOps.Monitoring reference src/SolarOps.Contracts
dotnet add tests/SolarOps.Monitoring.UnitTests        reference src/SolarOps.Monitoring
dotnet add tests/SolarOps.Monitoring.IntegrationTests reference src/SolarOps.Monitoring

echo "==> Feature folders (vertical slices — week 5 formalises this)"
mkdir -p src/SolarOps.Monitoring/Features/Sites
mkdir -p src/SolarOps.Monitoring/Features/Inverters
mkdir -p src/SolarOps.Monitoring/Features/Readings
mkdir -p src/SolarOps.Monitoring/Domain
mkdir -p src/SolarOps.Monitoring/Infrastructure

echo "==> Git hooks"
git config core.hooksPath .githooks || echo "   (not a git repo yet — run 'git init' then repeat this line)"

echo "==> Verifying it actually builds"
dotnet restore
dotnet build --configuration Release

echo ""
echo "==> Done. Next:"
echo "    1. git add -A && git commit -m \"chore: scaffold solution and repo conventions\""
echo "    2. Push to GitHub, then apply the ruleset in SETUP.md"
echo "    3. Packages come later, per week. Add them with:"
echo "         dotnet add <project> package <name>"
echo "       Central Package Management means the version lands in"
echo "       Directory.Packages.props automatically."
