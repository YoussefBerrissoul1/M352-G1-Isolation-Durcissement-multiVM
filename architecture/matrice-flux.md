# Matrice des flux

| Source | Destination | Flux autorisé |
|---|---|---|
| WAN | VM1 | TCP 80 et 443 via NAT |
| VM1 | VM2 | TCP 8080 |
| VM2 | VM3 | TCP 5432 |
| VM1 à VM3 | VM5 | Supervision et enrôlement, ports 514, 1514 et 1515 |
| VM1 à VM3 | pfSense | DNS 53 et NTP 123 |
| Bastion VM4 | VM1 à VM3 | SSH TCP 22 |
| Bastion VM4 | Toutes destinations | ICMP |

Les flux interzones non prévus sont refusés. Le rapport documente le test web depuis l’hôte. La validation depuis le WAN reste à effectuer.
