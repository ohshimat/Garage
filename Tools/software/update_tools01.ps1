# Garage TOOLS-01 updater 1.0 (Windows PowerShell 5.1+)
# Run from the TOOLS MASTER root, never from the USB.
# Default: preview. Only manifest-approved files are copied. No mirror or deletion.
[CmdletBinding()]
param(
    [Parameter(Mandatory=$true)]
    [ValidatePattern('^[A-Za-z]:?$')]
    [string]$DriveLetter,
    [switch]$Apply,
    [switch]$ReplaceChanged
)
$ErrorActionPreference = 'Stop'
$master = [IO.Path]::GetFullPath($PSScriptRoot).TrimEnd('\')
$letter = $DriveLetter.Substring(0,1).ToUpperInvariant()
$dest = $letter + ':\'
if ([IO.Path]::GetPathRoot($master) -ieq $dest) { throw 'Source and USB are on the same drive.' }
if ($ReplaceChanged -and -not $Apply) { throw '-ReplaceChanged requires -Apply.' }

function Get-Target {
    $v = Get-Volume -DriveLetter $letter
    $d = Get-Partition -DriveLetter $letter | Get-Disk
    if (@($v).Count -ne 1 -or @($d).Count -ne 1) { throw 'Ambiguous target.' }
    if ($v.FileSystemLabel -notin @('TOOLS','TOOLS-01') -or "$($d.BusType)" -ne 'USB') {
        throw 'Target must be a USB disk with volume label TOOLS or TOOLS-01.'
    }
    if ($d.IsBoot -or $d.IsSystem -or $d.IsReadOnly) { throw 'Unsafe target disk.' }
    [pscustomobject]@{ Label=$v.FileSystemLabel; Disk=$d.Number; Model=$d.FriendlyName; Size=$d.Size; Serial=$d.SerialNumber; Free=$v.SizeRemaining }
}
function Check-Path([string]$path) {
    $p = $path
    while ($p) {
        if (Test-Path -LiteralPath $p) {
            $item = Get-Item -LiteralPath $p -Force
            if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw "Reparse point refused: $p" }
        }
        $next = Split-Path -Path $p -Parent
        if (-not $next -or $next -eq $p) { break }
        $p = $next
    }
}
function Rel([string]$p) {
    $p = $p.Replace('/','\')
    if (-not $p -or $p -match '[:*?"<>|\[\]]' -or $p.StartsWith('\')) { throw "Invalid relative path: $p" }
    foreach ($part in $p.Split('\')) {
        if (-not $part -or $part -eq '.' -or $part -eq '..' -or $part.EndsWith('.') -or $part.EndsWith(' ')) { throw "Invalid path segment: $p" }
    }
    $p
}
function Hash([string]$p) { (Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash }
function Add-File([string]$rel) {
    $rel = Rel $rel
    $src = Join-Path $master $rel
    Check-Path $src
    if (-not (Test-Path -LiteralPath $src -PathType Leaf)) { throw "Approved file missing: $rel" }
    $files[$rel] = $src
}
function Add-Tree([string]$path) {
    Check-Path $path
    if (-not (Test-Path -LiteralPath $path -PathType Container)) { throw "Approved directory missing: $path" }
    foreach ($item in (Get-ChildItem -LiteralPath $path -Force)) {
        if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw "Reparse point refused: $($item.FullName)" }
        if ($item.PSIsContainer) { Add-Tree $item.FullName }
        else { Add-File $item.FullName.Substring($master.Length+1) }
    }
}
Check-Path $master
$target = Get-Target
$target | Select-Object Label,Disk,Model,Size,Serial,Free | Format-List | Out-Host
$manifest = Join-Path $master 'tools01_manifest.csv'
Check-Path $manifest
$rows = @(Import-Csv -LiteralPath $manifest)
$files = @{}
foreach ($row in $rows) {
    $rel = Rel $row.Path
    switch ($row.Mode) {
        'File' { Add-File $rel }
        'Tree' { Add-Tree (Join-Path $master $rel) }
        'Link' { }
        default { throw "Invalid manifest mode: $($row.Mode)" }
    }
}
# Link-only entries do not deploy unapproved software or create empty tool directories.
foreach ($row in ($rows | Where-Object Mode -eq 'Link')) {
    $rel = Rel $row.Path
    if ([IO.Path]::GetExtension($rel) -ine '.url') { throw "Link must be .url: $rel" }
    $parent = Split-Path $rel -Parent
    $folder = if ($parent) { Join-Path $dest $parent } else { $dest }
    Check-Path $folder
    $planned = @($files.Keys | Where-Object { $_.StartsWith($parent + '\',[StringComparison]::OrdinalIgnoreCase) }).Count -gt 0
    if ((Test-Path -LiteralPath $folder -PathType Container) -or $planned) { Add-File $rel }
}
$plan = @(foreach ($rel in ($files.Keys | Sort-Object)) {
    $src = $files[$rel]
    $dst = Join-Path $dest $rel
    Check-Path $dst
    $sh = Hash $src
    $dh = ''
    $action = 'ADD'
    if (Test-Path -LiteralPath $dst) {
        if (-not (Test-Path -LiteralPath $dst -PathType Leaf)) { throw "Destination is not a file: $dst" }
        $dh = Hash $dst
        $action = if ($sh -eq $dh) { 'SAME' } elseif ($ReplaceChanged) { 'REPLACE' } else { 'CONFLICT' }
    }
    [pscustomobject]@{Path=$rel; Action=$action; Bytes=(Get-Item -LiteralPath $src).Length; SourceSHA256=$sh; BeforeSHA256=$dh; Result='NOT_RUN'}
})
$plan | Format-Table Action,Path,Bytes -AutoSize | Out-Host
$changes = @($plan | Where-Object { $_.Action -in @('ADD','REPLACE') })
$conflicts = @($plan | Where-Object Action -eq 'CONFLICT')
Write-Host "Planned writes: $($changes.Count); conflicts (kept): $($conflicts.Count)"
if (-not $Apply) { Write-Host 'PREVIEW ONLY. Use -Apply to copy; differing files are kept unless -ReplaceChanged is specified.'; return }
if ($changes.Count -eq 0) { Write-Host 'No writes needed.'; if ($conflicts.Count) { throw 'Conflicts require review.' }; return }
$need = ($changes | Measure-Object Bytes -Sum).Sum
if ($need -gt $target.Free) { throw 'Insufficient free space (conservative estimate).' }
$phrase = "TOOLS-01 $letter"
if ((Read-Host "Confirm physical USB and type $phrase") -cne $phrase) { throw 'Cancelled.' }
$again = Get-Target
if ($again.Disk -ne $target.Disk -or $again.Serial -ne $target.Serial -or $again.Size -ne $target.Size -or $again.Label -ne $target.Label) { throw 'Target changed.' }
$stamp = (Get-Date -Format 'yyyyMMdd_HHmmss') + '_' + [Guid]::NewGuid().ToString('N').Substring(0,8)
$backup = Join-Path $master "UpdateBackups\$stamp"
$logDir = Join-Path $master 'UpdateLogs'
Check-Path $logDir
Check-Path $backup
New-Item -ItemType Directory -Path $logDir -Force | Out-Null
$log = Join-Path $logDir "TOOLS-01_$stamp.csv"
try {
    foreach ($entry in $plan) {
        $src = $files[$entry.Path]
        $dst = Join-Path $dest $entry.Path
        Check-Path $src
        Check-Path $dst
        if ($entry.Action -eq 'CONFLICT') { $entry.Result='KEPT'; continue }
        if ((Hash $src) -ne $entry.SourceSHA256) { throw "Source changed: $($entry.Path)" }
        if ($entry.Action -eq 'SAME') {
            if ((Hash $dst) -ne $entry.SourceSHA256) { throw "Destination changed: $($entry.Path)" }
            $entry.Result='VERIFIED'; continue
        }
        if ($entry.Action -eq 'ADD' -and (Test-Path -LiteralPath $dst)) { throw "New destination conflict: $dst" }
        if ($entry.Action -eq 'REPLACE') {
            if ((Hash $dst) -ne $entry.BeforeSHA256) { throw "Destination changed: $dst" }
            $old = Join-Path $backup $entry.Path
            Check-Path $old
            New-Item -ItemType Directory -Path (Split-Path $old -Parent) -Force | Out-Null
            [IO.File]::Copy($dst,$old,$false)
            if ((Hash $old) -ne $entry.BeforeSHA256) { throw "Backup verification failed: $old" }
        }
        New-Item -ItemType Directory -Path (Split-Path $dst -Parent) -Force | Out-Null
        $entry.Result='WRITING'
        [IO.File]::Copy($src,$dst,($entry.Action -eq 'REPLACE'))
        if ((Hash $dst) -ne $entry.SourceSHA256) { throw "SHA256 verification failed: $dst" }
        $entry.Result='VERIFIED'
    }
} finally {
    $plan | Export-Csv -LiteralPath $log -NoTypeInformation -Encoding UTF8
    Write-Host "Log: $log"
}
if ($conflicts.Count) { throw 'Update completed for non-conflicting files; unresolved conflicts remain.' }
Write-Host 'PASS: approved files copied/verified. Existing unrelated files were not deleted.'
