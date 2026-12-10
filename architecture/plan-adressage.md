# Plan d’adressage

<sub>[Accueil](../) › [Architecture](./) › Plan d’adressage</sub>

Chaque interface de VM0 dessert une zone distincte. Les trois serveurs applicatifs occupent des sous-réseaux séparés. Le bastion et le manager Wazuh partagent la zone ADMIN.

| Zone | Interface | Réseau | Machines |
|---|---|---|---|
| WAN | em0 | NAT VirtualBox | VM0 pfSense |
| DMZ | em1 | `192.168.10.0/24` | VM1 web `192.168.10.10` |
| APP | em2 | `192.168.20.0/24` | VM2 application `192.168.20.10` |
| BDD | em3 | `192.168.30.0/24` | VM3 base `192.168.30.10` |
| ADMIN | em4 | `192.168.40.0/24` | VM4 bastion `192.168.40.5` et VM5 Wazuh `192.168.40.10` |

Source : rapport G1, section 4.2.

[Schéma final](architecture-finale.png) · [Règles et captures pfSense](../configs/pfsense/README.md)

---

<div align="center">

[Accueil](../) · **Architecture** · [Configurations](../configs/) · [Preuves](../preuves/) · [Reproduction](../reproduction/PROCEDURE.md) · [Scripts](../scripts/) · [Rapport](../rapport/) · [Soutenance](../presentation/)

</div>
