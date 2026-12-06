[CmdletBinding()]
param(
    [string]$ZipPath = (Join-Path $env:USERPROFILE "Downloads\adc-portfolio-package.zip"),
    [string]$RepoName = "6-bit-counter-type-adc",
    [ValidateSet("private", "public")]
    [string]$Visibility = "private",
    [string]$Owner = ""
)

$ErrorActionPreference = "Stop"
$Description = "6-bit counter-type ADC designed and simulated in NI Multisim; includes lab report, circuit documentation, results, and prototype photo."

function Require-Command([string]$Name) {
    if (-not (Get-Command $Name -ErrorAction SilentlyContinue)) {
        throw "$Name is not installed or is not on PATH. Install it, reopen PowerShell, and rerun this script."
    }
}

Require-Command "git"
Require-Command "gh"

if (-not (Test-Path -LiteralPath $ZipPath -PathType Leaf)) {
    throw "ZIP file not found: $ZipPath`nDownload adc-portfolio-package.zip and set -ZipPath to its actual location."
}

$auth = gh auth status 2>&1
if ($LASTEXITCODE -ne 0) {
    throw "GitHub CLI is not authenticated. Run: gh auth login"
}

if ([string]::IsNullOrWhiteSpace($Owner)) {
    $Owner = (gh api user --jq .login).Trim()
    if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($Owner)) {
        throw "Could not determine the authenticated GitHub username."
    }
}

$FullName = "$Owner/$RepoName"
$WorkRoot = Join-Path $env:USERPROFILE "GitHub-Portfolio-Uploads"
$ExtractRoot = Join-Path $WorkRoot ("extract-" + [guid]::NewGuid().ToString("N"))
$ClonePath = Join-Path $WorkRoot $RepoName

New-Item -ItemType Directory -Force -Path $WorkRoot | Out-Null
New-Item -ItemType Directory -Force -Path $ExtractRoot | Out-Null

try {
    Expand-Archive -LiteralPath $ZipPath -DestinationPath $ExtractRoot -Force
    $Readme = Get-ChildItem -LiteralPath $ExtractRoot -Filter "README.md" -File -Recurse | Select-Object -First 1
    if (-not $Readme) {
        throw "The ZIP does not contain a README.md. Check that you downloaded the ADC portfolio package."
    }
    $SourceRoot = $Readme.Directory.FullName

    # Check whether the GitHub repository already exists.
    gh repo view $FullName --json name | Out-Null
    $RepoExists = ($LASTEXITCODE -eq 0)

    if (-not $RepoExists) {
        Write-Host "Creating $FullName as a $Visibility repository..."
        if ($Visibility -eq "private") {
            gh repo create $FullName --private --description $Description
        } else {
            gh repo create $FullName --public --description $Description
        }
        if ($LASTEXITCODE -ne 0) { throw "GitHub repository creation failed." }
    } else {
        Write-Host "Repository already exists: $FullName"
    }

    if (Test-Path -LiteralPath $ClonePath) {
        throw "Local destination already exists: $ClonePath`nMove or rename that folder, then rerun. The script will not overwrite it."
    }

    gh repo clone $FullName $ClonePath
    if ($LASTEXITCODE -ne 0) { throw "Could not clone $FullName." }

    # Refuse to overwrite any existing tracked or untracked project files.
    $SourceFiles = Get-ChildItem -LiteralPath $SourceRoot -File -Recurse
    foreach ($File in $SourceFiles) {
        $Relative = $File.FullName.Substring($SourceRoot.Length).TrimStart('\', '/')
        $Destination = Join-Path $ClonePath $Relative
        if (Test-Path -LiteralPath $Destination) {
            throw "A file already exists in the GitHub repository: $Relative`nNothing was overwritten. Use a new repository name or merge the files manually."
        }
    }

    foreach ($Item in Get-ChildItem -LiteralPath $SourceRoot -Force) {
        Copy-Item -LiteralPath $Item.FullName -Destination $ClonePath -Recurse
    }

    Push-Location $ClonePath
    try {
        git add -A
        if ($LASTEXITCODE -ne 0) { throw "git add failed." }

        $Changes = git status --porcelain
        if (-not $Changes) {
            Write-Host "No new changes to commit. Repository is already up to date."
        } else {
            $GitName = git config user.name
            $GitEmail = git config user.email
            if ([string]::IsNullOrWhiteSpace($GitName)) {
                $GitName = Read-Host "Enter the name to use for this Git commit"
                git config user.name $GitName
            }
            if ([string]::IsNullOrWhiteSpace($GitEmail)) {
                $GitEmail = Read-Host "Enter the email to use for this Git commit"
                git config user.email $GitEmail
            }

            git commit -m "Add 6-bit counter-type ADC portfolio project"
            if ($LASTEXITCODE -ne 0) { throw "git commit failed." }

            git push -u origin HEAD
            if ($LASTEXITCODE -ne 0) { throw "git push failed. Your local commit is retained; inspect the GitHub repository and rerun the push manually." }
        }
    }
    finally {
        Pop-Location
    }

    Write-Host ""
    Write-Host "Published successfully: https://github.com/$FullName" -ForegroundColor Green
    Write-Host "Visibility: $Visibility"
    Write-Host "Local clone: $ClonePath"
}
finally {
    if (Test-Path -LiteralPath $ExtractRoot) {
        Remove-Item -LiteralPath $ExtractRoot -Recurse -Force
    }
}
