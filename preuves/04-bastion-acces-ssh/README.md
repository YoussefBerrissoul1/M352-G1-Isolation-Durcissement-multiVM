# Administration par le bastion

<sub>[Accueil](../../) › [Preuves](../) › Administration par le bastion</sub>

Suivre le chemin SSH de la zone ADMIN aux serveurs Debian.

| Capture | Ce que montre la figure | Rapport |
|---|---|---:|
| [Figure 13](Figure_13.png) | Accès depuis ADMIN, alias SSH_TARGETS, règle ICMP et refus final. | [p. 14](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=14) |
| [Figure 14](Figure_14.png) | Alias SSH_TARGETS : 192.168.10.10, 192.168.20.10 et 192.168.30.10. | [p. 15](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=15) |
| [Figure 15](Figure_15.png) | Accès SSH à VM1 via le bastion VM4. vérification des paquets auditd, fail2ban, nftables et rsyslog. | [p. 15](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=15) |
| [Figure 16](Figure_16.png) | Accès SSH à VM2 via le bastion VM4. mêmes paquets installés. | [p. 16](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=16) |
| [Figure 51](Figure_51.png) | Accès SSH à VM2 via le bastion VM4 (rebond), vue complémentaire. | [p. 33](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=33) |

Les références du tableau suivent la numérotation du rapport final. Les fichiers préfixés par `Fig` et deux chiffres proviennent de la version préparatoire.


---

| [← Publication du serveur web](../03-nat-publication/) | [Index des preuves](../) | [Résolution DNS et synchronisation NTP →](../05-dns-ntp/) |
|:---|:---:|---:|

<div align="center">

[Accueil](../../) · [Architecture](../../architecture/) · [Configurations](../../configs/) · **Preuves** · [Reproduction](../../reproduction/PROCEDURE.md) · [Scripts](../../scripts/) · [Rapport](../../rapport/) · [Soutenance](../../presentation/)

</div>
