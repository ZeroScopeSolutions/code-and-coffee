function NetworkMenu {
    Clear-Host
    Write-Host "===== Network Diagnostic Tool =====" -ForegroundColor Green
    Write-Host "1. View Local IP and Gateway Info "
    Write-Host "2. Ping or Traceroute to a host"
    Write-Host "3. Test TCP port"
    Write-Host "4. DNS Lookup "
    Write-Host "q. Quit "
    Write-Host "===================================" -ForegroundColor Green
}

do {
    NetworkMenu
    $choice = Read-Host "Select an Option"

    switch ($choice) {
        '1' {
            Get-NetIPConfiguration | Select-Object InterfaceAlias, IPv4Address, IPv4DefaultGateway, DNSServer | Format-Table -AutoSize
            Pause
        }

        '2' {
            $ip = Read-Host "Enter An IP address or domain"
            Test-NetConnection -ComputerName $ip -TraceRoute
            Pause
        }

        '3' {
            $ip = Read-Host "Enter An IP address or domain"
            $port = Read-Host "Enter TCP Port Number"
            Test-NetConnection -ComputerName $ip -Port $port
            Pause
        }

        '4' {
            $dns = Read-Host "Enter DNS to resolve"
            Clear-DnsClientCache
            Write-Host "DNS Cache Flushed" -ForegroundColor Green
            if ($dns) {
                Resolve-DnsName -Name $dns
            }
            Pause
        }

        'q' { Write-Host "Exiting..." }
        default { Write-Host "Invalid selection." -ForegroundColor Red; Start-Sleep -Seconds 1 }
    }
} while ($choice -ne 'q')
