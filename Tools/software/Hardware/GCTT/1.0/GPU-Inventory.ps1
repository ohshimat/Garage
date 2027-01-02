# Garage GPU Inventory 1.0 - read-only
$ErrorActionPreference = 'Stop'
$smi = (Get-Command nvidia-smi.exe -CommandType Application -ErrorAction Stop).Source
& $smi
if ($LASTEXITCODE -ne 0) { throw "nvidia-smi exit code: $LASTEXITCODE" }
& $smi '--query-gpu=index,name,pci.bus_id,driver_version,pcie.link.gen.current,pcie.link.gen.max,pcie.link.width.current,pcie.link.width.max' '--format=csv'
if ($LASTEXITCODE -ne 0) { throw "nvidia-smi exit code: $LASTEXITCODE" }
