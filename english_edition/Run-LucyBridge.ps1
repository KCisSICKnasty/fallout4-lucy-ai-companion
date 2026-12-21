param(
    [string]$PythonExe = ""
)

$ErrorActionPreference = "Stop"
$Author = "kcissicknasty"
$launcher = Join-Path $PSScriptRoot "start_lucy_bridge.py"

if (-not (Test-Path -LiteralPath $launcher)) {
    throw "Launcher not found: $launcher"
}

if ([string]::IsNullOrWhiteSpace($PythonExe)) {
    foreach ($venvName in @(".venv", "venv")) {
        $candidate = Join-Path $PSScriptRoot "$venvName\Scripts\python.exe"
        if (Test-Path -LiteralPath $candidate) {
            $PythonExe = $candidate
            break
        }
    }
}

if ([string]::IsNullOrWhiteSpace($PythonExe)) {
    if (Get-Command py -ErrorAction SilentlyContinue) {
        $PythonExe = "py"
        Write-Host "[$Author] Starting Lucy AI Bridge via py -3"
        & py -3 $launcher
        exit $LASTEXITCODE
    }
    $PythonExe = "python"
}

Write-Host "[$Author] Starting Lucy AI Bridge via $PythonExe"
& $PythonExe $launcher
exit $LASTEXITCODE
