Garage TOOLS-01 update kit v1.0 (2027-01-02)

Place these files at the existing TOOLS MASTER root, not on the USB.
The full GCTT v1.0 package is required by the default manifest.
Usage.url files link to the Garage tool-specific guide; shortcuts alone are not software installations.

1. Identify the actual USB drive in Explorer. Label must be TOOLS or TOOLS-01, disk bus USB.
2. Open 64-bit PowerShell in the master root. H is an example; change it to your USB letter.
   .\update_tools01.ps1 -DriveLetter H
3. Review the plan, physical medium and licensing. To apply:
   .\update_tools01.ps1 -DriveLetter H -Apply
   Type TOOLS-01 H only after confirming the target.
4. Conflicting existing files are kept by default. If explicitly approved, use -Apply -ReplaceChanged;
   originals are copied and SHA256-verified in master UpdateBackups before replacement.
5. Check UpdateLogs CSV and any error. Do not unplug during copy. Safely eject after completion.

Manifest modes: File = one approved file; Tree = all files of a deliberately approved clean version folder;
Link = .url shortcut copied only when the matching USB folder exists or is scheduled to receive files.
The default approves only the 10 GCTT package files and links. Review exact versions and license before adding File/Tree rows.
No automatic internet download, install, deletion, mirror, or global execution policy change.
Do not copy private files, keys, generated logs, or unapproved software into an approved Tree.
The updater does not update SoftwareInventory.csv automatically; reconcile the inventory after verification.
Not yet tested on Windows/TOOLS-01. First run preview. Offline local manuals remain useful.
Guide: https://ohshimat.github.io/Garage/Tools/Tools01Update.html
