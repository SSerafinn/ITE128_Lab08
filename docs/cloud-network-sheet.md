# Cloud Network Sheet

| Setting | Command | Your value |
|---|---|---|
| Hostname | `hostname` | |
| Interface name | `ip -br a` | |
| Private IPv4 address / prefix | `ip -br a` | |
| Public IPv4 address | EC2 console, instance details | |
| Default gateway | `ip route` | |
| DNS server | `resolvectl dns` | |
| Number of CPUs / memory / disk | `nproc`, `free -h`, `df -h /` | |

Why does the public IPv4 address not appear in `ip -br a`?

______________________________________________________________
