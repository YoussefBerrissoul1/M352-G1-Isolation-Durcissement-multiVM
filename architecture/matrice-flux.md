# Matrice des flux

<sub>[Accueil](../) › [Architecture](./) › Matrice des flux</sub>

La liste blanche ci-dessous décrit les communications prévues entre zones. Les règles se lisent depuis l’interface de la machine qui initie la connexion.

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

[Schéma final](architecture-finale.png) · [Règles et captures pfSense](../configs/pfsense/README.md)

---

<div align="center">

[Accueil](../) · **Architecture** · [Configurations](../configs/) · [Preuves](../preuves/) · [Reproduction](../reproduction/PROCEDURE.md) · [Scripts](../scripts/) · [Rapport](../rapport/) · [Soutenance](../presentation/)

</div>
