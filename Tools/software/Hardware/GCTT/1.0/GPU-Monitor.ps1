# Garage GPU Monitor 1.0
# Read-only NVIDIA-SMI sampling. Ctrl+C stops monitoring.
# Supply an optional new CSV path for simultaneous screen display and logging.
[CmdletBinding()]
param(
    [string]$GpuId,
    [ValidateRange(1,60)]
    [int]$IntervalSeconds = 1,
    [string]$CsvPath
)
$ErrorActionPreference = 'Stop'
$smi = (Get-Command nvidia-smi.exe -CommandType Application -ErrorAction Stop).Source
$fields = 'timestamp,index,name,pci.bus_id,pcie.link.gen.current,pcie.link.width.current,temperature.gpu,power.draw,utilization.gpu,memory.used'
$cli = @("--query-gpu=$fields", '--format=csv', '-l', "$IntervalSeconds")
if ($GpuId) { $cli += @('-i', $GpuId) }
if ($CsvPath) {
    $full = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($CsvPath)
    if (Test-Path -LiteralPath $full) { throw "File already exists: $full" }
    if (-not (Test-Path -LiteralPath (Split-Path -Parent $full) -PathType Container)) { throw 'CSV parent directory not found.' }
    & $smi @cli | Tee-Object -FilePath $full
} else {
    & $smi @cli
}
if ($LASTEXITCODE -ne 0) { throw "nvidia-smi exit code: $LASTEXITCODE" }
