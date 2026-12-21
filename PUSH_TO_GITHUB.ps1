$ErrorActionPreference = 'Stop'
$repoUrl = 'https://github.com/Nithu999/Machine-Learning-Learning-Practicals.git'
$sourceDir = $PSScriptRoot
$workDir = Join-Path $env:TEMP ('ml-practicals-push-' + [guid]::NewGuid().ToString('N'))
$repoDir = Join-Path $workDir 'repo'

function Invoke-Git {
    param([string[]]$GitArgs)
    & git @GitArgs
    if ($LASTEXITCODE -ne 0) {
        throw "Git command failed: git $($GitArgs -join ' ')"
    }
}

try {
    if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
        throw 'Git is not installed. Install Git for Windows, then run this file again.'
    }

    Write-Host 'Cloning your GitHub repository...' -ForegroundColor Cyan
    New-Item -ItemType Directory -Path $workDir -Force | Out-Null
    Invoke-Git -GitArgs @('clone', $repoUrl, $repoDir)

    Write-Host 'Copying the ML practical notebooks and datasets...' -ForegroundColor Cyan
    Get-ChildItem -LiteralPath $sourceDir -Force |
        Where-Object { $_.Name -notin @('PUSH_TO_GITHUB.ps1', 'PUSH_TO_GITHUB.cmd') } |
        ForEach-Object {
            Copy-Item -LiteralPath $_.FullName -Destination $repoDir -Recurse -Force
        }

    $userName = (& git config --global user.name 2>$null)
    if (-not $userName) {
        $userName = Read-Host 'Enter your Git commit name'
        Invoke-Git -GitArgs @('-C', $repoDir, 'config', 'user.name', $userName)
    }
    $userEmail = (& git config --global user.email 2>$null)
    if (-not $userEmail) {
        $userEmail = Read-Host 'Enter your Git commit email'
        Invoke-Git -GitArgs @('-C', $repoDir, 'config', 'user.email', $userEmail)
    }

    Invoke-Git -GitArgs @('-C', $repoDir, 'add', '--all')
    $changes = & git -C $repoDir status --porcelain
    if (-not $changes) {
        Write-Host 'The repository already contains these files. Nothing new to push.' -ForegroundColor Yellow
    }
    else {
        Invoke-Git -GitArgs @('-C', $repoDir, 'commit', '-m', 'feat: add machine learning practical notebooks')
        Write-Host 'Pushing files to GitHub. Complete the browser sign-in if Git asks.' -ForegroundColor Cyan
        Invoke-Git -GitArgs @('-C', $repoDir, 'push', 'origin', 'main')
        Write-Host 'Upload completed successfully.' -ForegroundColor Green
    }

    Write-Host "Repository: https://github.com/Nithu999/Machine-Learning-Learning-Practicals" -ForegroundColor Green
}
catch {
    Write-Host "Upload did not finish: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host 'Check that Git for Windows is installed and that GitHub sign-in is available.' -ForegroundColor Yellow
}
finally {
    if (Test-Path $workDir) {
        Remove-Item -LiteralPath $workDir -Recurse -Force -ErrorAction SilentlyContinue
    }
    Write-Host ''
    Read-Host 'Press Enter to close'
}
