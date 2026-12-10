# Segmentation et filtrage pfSense

<sub>[Accueil](../../) › [Preuves](../) › Segmentation et filtrage pfSense</sub>

Lire les règles dans leur ordre d’application sur chaque interface source.

| Capture | Ce que montre la figure | Rapport |
|---|---|---:|
| [Figure 2](Figure_02.png) | pfSense : affectation des interfaces WAN, ADMIN, DMZ, APP et BDD. | [p. 10](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=10) |
| [Figure 3](Figure_03.png) | Interface WAN avant publication : aucune règle, tout trafic entrant bloqué par défaut. | [p. 11](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=11) |
| [Figure 4](Figure_04.png) | Tableau de bord pfSense et avertissement relatif au compte administrateur. | [p. 11](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=11) |
| [Figure 5](Figure_05.png) | Règles DMZ, première version : trois règles dont le refus final. | [p. 12](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=12) |
| [Figure 6](Figure_06.png) | Règles DMZ, version finale : web vers application (8080), journaux, DNS/NTP, « Deny all DMZ ». | [p. 12](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=12) |
| [Figure 7](Figure_07.png) | Règles APP, première version. | [p. 12](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=12) |
| [Figure 8](Figure_08.png) | Règles APP, version finale : application vers base (5432), journaux, DNS/NTP, refus par défaut. | [p. 13](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=13) |
| [Figure 9](Figure_09.png) | Règles BDD, première version. | [p. 13](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=13) |
| [Figure 10](Figure_10.png) | Règles BDD, version finale : journaux vers le SOC, DNS/NTP, refus par défaut. | [p. 13](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=13) |
| [Figure 17](Figure_17.png) | Alias de ports : SOC_PORTS pour les journaux et INFRA_PORTS pour DNS et NTP. | [p. 16](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=16) |
| [Figure 18](Figure_18.png) | Alias de ports dans pfSense (vue complémentaire). | [p. 17](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=17) |

Les références du tableau suivent la numérotation du rapport final. Les fichiers préfixés par `Fig` et deux chiffres proviennent de la version préparatoire.


---

| [← Topologie de la maquette](../01-architecture/) | [Index des preuves](../) | [Publication du serveur web →](../03-nat-publication/) |
|:---|:---:|---:|

<div align="center">

[Accueil](../../) · [Architecture](../../architecture/) · [Configurations](../../configs/) · **Preuves** · [Reproduction](../../reproduction/PROCEDURE.md) · [Scripts](../../scripts/) · [Rapport](../../rapport/) · [Soutenance](../../presentation/)

</div>
