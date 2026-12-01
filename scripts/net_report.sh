#!/bin/bash
# net_report.sh - one-screen summary of this server's network settings
iface="ens5"
addr=$(hostname -I)
gateway=$(ip route show default | cut -d' ' -f3)
dns=$(resolvectl dns "$iface" | cut -d: -f2)

if ip route show default | grep -q "proto dhcp"; then
    mode="DHCP"
else
    mode="static"
fi

if ping -c 1 -W 2 8.8.8.8 &> /dev/null; then
    internet="reachable"
else
    internet="NOT reachable"
fi

if getent hosts dns.google &> /dev/null; then
    names="working"
else
    names="NOT working"
fi

echo "===== Network report: $(hostname) ====="
echo "Interface : $iface"
echo "Address   : $addr"
echo "Gateway   : $gateway"
echo "DNS       :$dns"
echo "Mode      : $mode"
echo "Internet  : $internet"
echo "DNS test  : $names"
