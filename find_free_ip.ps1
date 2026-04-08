$network = "192.168.1"
$range = 1..254

Write-Host "Network Scan..."

foreach ($i in $range) {
    $ip = "$network.$i"
    ping -n 1 -w 50 $ip | Out-Null
}

Write-Host "Reading the ARP table..."

$arp = arp -a

$usedIPs = @()

foreach ($line in $arp) {
    if ($line -match "(\d+\.\d+\.\d+\.\d+)") {
        $usedIPs += $Matches[1]
    }
}

Write-Host "`nBusy IPs:"
$usedIPs | Sort-Object

Write-Host "`nFree IPs:"

foreach ($i in $range) {

    $ip = "$network.$i"

    if ($usedIPs -notcontains $ip) {
        Write-Output $ip
    }

}