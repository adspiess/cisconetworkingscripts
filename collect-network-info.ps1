$outputFile = "C:\Temp\network-info.txt"

"===== HOSTNAME =====" | Out-File $outputFile
hostname | Out-File $outputFile -Append

"`n===== IP CONFIGURATION =====" | Out-File $outputFile -Append
ipconfig /all | Out-File $outputFile -Append

"`n===== ROUTING TABLE =====" | Out-File $outputFile -Append
route print | Out-File $outputFile -Append

Write-Host "Network information saved to $outputFile"
