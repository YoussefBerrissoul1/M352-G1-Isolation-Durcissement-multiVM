# Publication du serveur web

<sub>[Accueil](../../) › [Preuves](../) › Publication du serveur web</sub>

Les redirections WAN configurées et la page Nginx consultée depuis l’hôte documentent deux étapes distinctes.

| Capture | Ce que montre la figure | Rapport |
|---|---|---:|
| [Figure 11](Figure_11.png) | Redirection NAT WAN : TCP 80 vers 192.168.10.10 (Nginx). | [p. 14](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=14) |
| [Figure 12](Figure_12.png) | Redirections NAT WAN : TCP 80 et TCP 443 vers 192.168.10.10. | [p. 14](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=14) |
| [Figure 46](Figure_46.png) | Page d’accueil de Nginx sur VM1, consultée via une redirection de port locale (127.0.0.1:8081). | [p. 30](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=30) |

Les références du tableau suivent la numérotation du rapport final. Les fichiers préfixés par `Fig` et deux chiffres proviennent de la version préparatoire.


---

| [← Segmentation et filtrage pfSense](../02-pfsense-segmentation-regles/) | [Index des preuves](../) | [Administration par le bastion →](../04-bastion-acces-ssh/) |
|:---|:---:|---:|

<div align="center">

[Accueil](../../) · [Architecture](../../architecture/) · [Configurations](../../configs/) · **Preuves** · [Reproduction](../../reproduction/PROCEDURE.md) · [Scripts](../../scripts/) · [Rapport](../../rapport/) · [Soutenance](../../presentation/)

</div>
