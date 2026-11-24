# Preuves du groupe G1

Numérotation du rapport final.

- [Figure 2](Figure_02.png) — pfSense : affectation des interfaces WAN, ADMIN, DMZ, APP et BDD. ([page 10 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=10))
- [Figure 3](Figure_03.png) — Interface WAN avant publication : aucune règle, tout trafic entrant bloqué par défaut. ([page 11 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=11))
- [Figure 4](Figure_04.png) — Tableau de bord pfSense : version 2.6.0, session administrateur issue de 192.168.40.5 et avertissement sur le mot de ([page 11 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=11))
- [Figure 5](Figure_05.png) — Règles DMZ, première version : trois règles dont le refus final. ([page 12 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=12))
- [Figure 6](Figure_06.png) — Règles DMZ, version finale : web vers application (8080), journaux, DNS/NTP, « Deny all DMZ ». ([page 12 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=12))
- [Figure 7](Figure_07.png) — Règles APP, première version. ([page 12 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=12))
- [Figure 8](Figure_08.png) — Règles APP, version finale : application vers base (5432), journaux, DNS/NTP, refus par défaut. ([page 13 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=13))
- [Figure 9](Figure_09.png) — Règles BDD, première version. ([page 13 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=13))
- [Figure 10](Figure_10.png) — Règles BDD, version finale : journaux vers le SOC, DNS/NTP, refus par défaut. ([page 13 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=13))
- [Figure 17](Figure_17.png) — Alias de ports : SOC_PORTS pour les journaux et INFRA_PORTS pour DNS et NTP. ([page 16 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=16))
- [Figure 18](Figure_18.png) — Alias de ports dans pfSense (vue complémentaire). ([page 17 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=17))

Le fichier Fig07.png est un extrait de la version préparatoire. Les liens ci-dessus suivent la version finale.
