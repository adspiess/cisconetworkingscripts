$devices = @(
    "192.168.1.1",
    "192.168.1.10",
    "192.168.1.20"
)

foreach ($device in $devices) {

    if (Test-Connection -ComputerName $device -Count 2 -Quiet) {
        Write-Host "$device is ONLINE"
    }
    else {
        Write-Host "$device is OFFLINE"
    }
}
