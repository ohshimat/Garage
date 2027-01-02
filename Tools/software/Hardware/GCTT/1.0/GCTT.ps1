# Garage CUDA Transfer Test 1.0 - packaged from 2027-01-02 FIAT4500 test
# Windows x64; review before running. No installer or persistent settings.
[CmdletBinding()]
param(
    [Parameter(Mandatory=$true)]
    [ValidatePattern('^(?:[0-9A-Fa-f]{4}:)?[0-9A-Fa-f]{2}:[0-9A-Fa-f]{2}\.[0-7]$')]
    [string]$BusId,
    [Parameter(Mandatory=$true)]
    [ValidateNotNullOrEmpty()]
    [string]$ExpectedName
)
$ErrorActionPreference = 'Stop'
if (-not [Environment]::Is64BitProcess) { throw 'Use 64-bit PowerShell.' }
if (-not (Test-Path "$env:windir\System32\nvcuda.dll")) { throw 'NVIDIA CUDA driver not found.' }
if ($BusId.Length -eq 7) { $BusId = "0000:$BusId" }
if (-not ('GarageCudaTransferV1' -as [type])) {
Add-Type -TypeDefinition @'
using System;
using System.Text;
using System.Diagnostics;
using System.Runtime.InteropServices;
public class GarageCudaTransferV1
{
    [DllImport("nvcuda.dll")]
    static extern int cuInit(uint flags);
    [DllImport("nvcuda.dll", CharSet=CharSet.Ansi, ExactSpelling=true)]
    static extern int cuDeviceGetByPCIBusId(out int dev, string bus);
    [DllImport("nvcuda.dll", CharSet=CharSet.Ansi, ExactSpelling=true)]
    static extern int cuDeviceGetName(StringBuilder name, int len, int dev);
    [DllImport("nvcuda.dll")]
    static extern int cuDevicePrimaryCtxRetain(out IntPtr ctx, int dev);
    [DllImport("nvcuda.dll")]
    static extern int cuDevicePrimaryCtxRelease_v2(int dev);
    [DllImport("nvcuda.dll")]
    static extern int cuCtxGetCurrent(out IntPtr ctx);
    [DllImport("nvcuda.dll")]
    static extern int cuCtxSetCurrent(IntPtr ctx);
    [DllImport("nvcuda.dll")]
    static extern int cuMemAlloc_v2(out ulong ptr, UIntPtr size);
    [DllImport("nvcuda.dll")]
    static extern int cuMemFree_v2(ulong ptr);
    [DllImport("nvcuda.dll")]
    static extern int cuMemcpyHtoD_v2(ulong dst, IntPtr src, UIntPtr size);
    [DllImport("nvcuda.dll")]
    static extern int cuMemcpyDtoH_v2(IntPtr dst, ulong src, UIntPtr size);
    static void Check(int result, string api)
    {
        if (result != 0) throw new Exception(api + " CUDA error: " + result);
    }
    public static void Run(string bus, string expected)
    {
        Check(cuInit(0), "cuInit");
        int dev;
        Check(cuDeviceGetByPCIBusId(out dev, bus), "Device selection");
        StringBuilder name = new StringBuilder(256);
        Check(cuDeviceGetName(name, 256, dev), "Device name");
        if (!String.Equals(name.ToString(), expected, StringComparison.OrdinalIgnoreCase))
            throw new Exception("Unexpected GPU: " + name + "; expected " + expected);
        Console.WriteLine("Target: " + name);
        Console.WriteLine("PCI Bus: " + bus);
        IntPtr previous;
        Check(cuCtxGetCurrent(out previous), "Current context");
        IntPtr ctx;
        Check(cuDevicePrimaryCtxRetain(out ctx, dev), "Context retain");
        ulong ptr = 0;
        GCHandle hs = new GCHandle(), hd = new GCHandle();
        int cycles = 0;
        double elapsed = 0;
        bool contextSet = false;
        try
        {
            Check(cuCtxSetCurrent(ctx), "Set context");
            contextSet = true;
            int bytes = 32 * 1024 * 1024;
            UIntPtr size = new UIntPtr((uint)bytes);
            byte[] src = new byte[bytes], dst = new byte[bytes];
            new Random(20270102).NextBytes(src);
            hs = GCHandle.Alloc(src, GCHandleType.Pinned);
            hd = GCHandle.Alloc(dst, GCHandleType.Pinned);
            Check(cuMemAlloc_v2(out ptr, size), "GPU allocation");
            Stopwatch sw = Stopwatch.StartNew();
            Console.WriteLine("Transfer test started.");
            while (sw.Elapsed.TotalSeconds < 10)
            {
                src[0] = (byte)(cycles % 256);
                Check(cuMemcpyHtoD_v2(ptr, hs.AddrOfPinnedObject(), size), "HtoD");
                Check(cuMemcpyDtoH_v2(hd.AddrOfPinnedObject(), ptr, size), "DtoH");
                for (int i = 0; i < bytes; i++)
                    if (src[i] != dst[i]) throw new Exception("Data mismatch at " + i);
                cycles++;
            }
            sw.Stop();
            elapsed = sw.Elapsed.TotalSeconds;
        }
        finally
        {
            int free = 0, restore = 0, release = 0;
            if (ptr != 0) free = cuMemFree_v2(ptr);
            if (hs.IsAllocated) hs.Free();
            if (hd.IsAllocated) hd.Free();
            if (contextSet) restore = cuCtxSetCurrent(previous);
            release = cuDevicePrimaryCtxRelease_v2(dev);
            Check(free, "Free GPU memory");
            Check(restore, "Restore context");
            Check(release, "Release context");
        }
        if (cycles == 0) throw new Exception("No transfers completed");
        Console.WriteLine("Cycles: " + cycles);
        Console.WriteLine("Seconds: " + elapsed.ToString("F2"));
        Console.WriteLine("Total transferred MiB: " + (cycles * 64L));
        Console.WriteLine("PASS: All data matched");
    }
}
'@
}
[GarageCudaTransferV1]::Run($BusId, $ExpectedName)
