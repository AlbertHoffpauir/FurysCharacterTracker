# Fury's Character Toolset - Auto Export
# Writes "ESO Characters.csv" to Documents\Elder Scrolls Online by itself, a few seconds after you
# click Export to Excel in game. Nothing to run by hand once it is on.
#
#   Turn On Auto Export.cmd   starts it now and every time you sign in to Windows (no admin needed)
#   Turn Off Auto Export.cmd  stops it and removes its scheduled task
#
# It starts from a scheduled task you can see in Task Scheduler ("Fury's Character Toolset Auto
# Export"), not from a hidden file in the Startup folder. Turning it on or off also removes the
# Startup .vbs that versions before 2026.12.24.05 used.
#
# How it works: the Export button saves a timestamp and reloads the UI, which makes ESO write its
# saved data. This watches that file (in the live and liveeu game folders); when one holds a newer
# timestamp than the last export, it runs ExportToExcel.ps1. It checks every few seconds and uses
# next to no CPU.

param([switch]$On, [switch]$Off, [switch]$Watch)

$dir       = Split-Path -Parent $MyInvocation.MyCommand.Path
$docs      = [Environment]::GetFolderPath('MyDocuments')
$outDir    = Join-Path $docs 'Elder Scrolls Online'
# The NA game folder (live) and the EU one (liveeu): whichever of them is there.
$savedVars = foreach ($folder in 'live', 'liveeu') { Join-Path $outDir "$folder\SavedVariables\FurysCharacterTracker.lua" }
$outFile   = Join-Path $outDir 'ESO Characters.csv'
$stateFile = Join-Path $dir 'AutoExport.state'
$logFile   = Join-Path $dir 'AutoExport.log'
$taskName  = "Fury's Character Toolset Auto Export"
# Older versions started the watcher from this file; it is removed whenever Auto Export is switched.
$oldVbs    = Join-Path ([Environment]::GetFolderPath('Startup')) "Fury's Character Tracker Auto Export.vbs"

function Log($text) {
    Add-Content -LiteralPath $logFile -Value ("{0}  {1}" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $text)
}

function Stop-Watchers {
    Get-CimInstance Win32_Process -Filter "Name = 'powershell.exe'" |
        Where-Object { $_.CommandLine -like '*AutoExport.ps1*-Watch*' -and $_.ProcessId -ne $PID } |
        ForEach-Object { Invoke-CimMethod -InputObject $_ -MethodName Terminate | Out-Null }
}

function Remove-Task {
    Remove-Item -LiteralPath $oldVbs -ErrorAction SilentlyContinue
    if (Get-ScheduledTask -TaskName $taskName -ErrorAction SilentlyContinue) {
        Stop-ScheduledTask -TaskName $taskName -ErrorAction SilentlyContinue
        Unregister-ScheduledTask -TaskName $taskName -Confirm:$false
    }
    Stop-Watchers
}

if ($On) {
    Remove-Task
    # A task for this Windows user only, at sign-in, with no time limit (the watcher runs until you
    # sign out). conhost.exe keeps the console a plain one that -WindowStyle Hidden can hide.
    $user      = "$env:USERDOMAIN\$env:USERNAME"
    $arguments = "powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass " +
                 "-File ""$($MyInvocation.MyCommand.Path)"" -Watch"
    $action    = New-ScheduledTaskAction -Execute 'conhost.exe' -Argument $arguments -WorkingDirectory $dir
    $trigger   = New-ScheduledTaskTrigger -AtLogOn -User $user
    $principal = New-ScheduledTaskPrincipal -UserId $user -LogonType Interactive -RunLevel Limited
    $settings  = New-ScheduledTaskSettingsSet -ExecutionTimeLimit ([TimeSpan]::Zero) `
                     -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -MultipleInstances IgnoreNew
    try {
        Register-ScheduledTask -TaskName $taskName -Action $action -Trigger $trigger -Principal $principal `
            -Settings $settings -Description 'Writes ESO Characters.csv after Export to Excel in game.' `
            -ErrorAction Stop | Out-Null
        Start-ScheduledTask -TaskName $taskName
    }
    catch {
        Log ("Could not turn on: " + $_.Exception.Message)
        Write-Host ("Auto Export could not be turned on: " + $_.Exception.Message) -ForegroundColor Red
        exit 1
    }
    Log 'Auto Export turned on'
    Write-Host 'Auto Export is on. It runs in the background now and every time you sign in to Windows.' -ForegroundColor Green
    Write-Host "Click Export to Excel in game and ESO Characters.csv appears in $outDir a few seconds later."
    Write-Host "You can see it in Task Scheduler as ""$taskName""."
    exit 0
}

if ($Off) {
    Remove-Task
    Log 'Auto Export turned off'
    Write-Host 'Auto Export is off. You can still run ExportToExcel.cmd by hand.' -ForegroundColor Yellow
    exit 0
}

if (-not $Watch) {
    Write-Host 'Use "Turn On Auto Export.cmd" or "Turn Off Auto Export.cmd" in this folder.'
    exit 0
}

# --- Watching -------------------------------------------------------------------------------------

$created = $false
$mutex = New-Object System.Threading.Mutex($false, 'FurysCharacterTrackerAutoExport', [ref]$created)
if (-not $created) { exit 0 }   # already running

Log 'Watching for exports'
$lastWrite = @{}
while ($true) {
    Start-Sleep -Seconds 3
    try {
        $changed = $false
        foreach ($path in $savedVars) {
            if (-not (Test-Path -LiteralPath $path)) { continue }
            $write = (Get-Item -LiteralPath $path).LastWriteTimeUtc
            if ($lastWrite[$path] -ne $write) { $lastWrite[$path] = $write; $changed = $true }
        }
        if (-not $changed) { continue }
        Start-Sleep -Seconds 2   # let ESO finish writing the file

        # The newest export request of any account in any of the files.
        $requested = 0L
        foreach ($path in $savedVars) {
            if (-not (Test-Path -LiteralPath $path)) { continue }
            foreach ($m in [regex]::Matches([System.IO.File]::ReadAllText($path), '\["exportRequestedAt"\]\s*=\s*(\d+)')) {
                $value = [long]$m.Groups[1].Value
                if ($value -gt $requested) { $requested = $value }
            }
        }
        $done = 0L
        if (Test-Path -LiteralPath $stateFile) { [long]::TryParse((Get-Content -LiteralPath $stateFile -Raw).Trim(), [ref]$done) | Out-Null }
        if ($requested -le $done) { continue }

        # If Excel has the file open it can't be replaced: write a dated copy beside it instead.
        $target = $outFile
        try { [System.IO.File]::Open($outFile, 'OpenOrCreate', 'ReadWrite', 'None').Dispose() }
        catch { $target = Join-Path $outDir ("ESO Characters {0}.csv" -f (Get-Date -Format 'yyyy-MM-dd HHmm')) }

        $global:LASTEXITCODE = 0
        & (Join-Path $dir 'ExportToExcel.ps1') -OutFile $target -NoOpen | Out-Null
        # Only a finished export counts as done; a failed one is tried again at the next change.
        if ($LASTEXITCODE -ne 0) { Log "Export failed (exit code $LASTEXITCODE)"; continue }
        Set-Content -LiteralPath $stateFile -Value $requested
        Log "Exported to $target"
    }
    catch {
        Log ("Error: " + $_.Exception.Message)
    }
}
