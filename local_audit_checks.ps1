# Task 3: Local System Security & Remediation Verification Script (Windows PowerShell)

Write-Host "=== 1. Check Listening TCP Ports ===" -ForegroundColor Cyan
Get-NetTCPConnection -State Listen | Select-Object LocalAddress, LocalPort, OwningProcess | Sort-Object LocalPort | Format-Table -AutoSize

Write-Host "=== 2. Check SMB Server Signing Configuration ===" -ForegroundColor Cyan
Get-SmbServerConfiguration | Select-Object EnableSMB1Protocol, EnableSecuritySignature, RequireSecuritySignature

Write-Host "=== 3. Check for Unquoted Service Paths ===" -ForegroundColor Cyan
Get-WmiObject win32_service | Where-Object {
    $_.PathName -and $_.PathName -notlike '"*' -and $_.PathName -like '* *' -and $_.PathName -notlike 'C:\Windows\*'
} | Select-Object Name, DisplayName, StartMode, PathName | Format-Table -AutoSize

Write-Host "=== 4. Recent Windows Security Updates ===" -ForegroundColor Cyan
Get-HotFix | Sort-Object InstalledOn -Descending | Select-Object -First 5 HotFixID, Description, InstalledOn | Format-Table -AutoSize
