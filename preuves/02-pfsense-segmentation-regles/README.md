# Segmentation et filtrage pfSense

Lire les règles dans leur ordre d’application sur chaque interface source.

## Figures du rapport final

- [Figure 2](Figure_02.png) — pfSense : affectation des interfaces WAN, ADMIN, DMZ, APP et BDD. ([page 10 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=10))
- [Figure 3](Figure_03.png) — Interface WAN avant publication : aucune règle, tout trafic entrant bloqué par défaut. ([page 11 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=11))
- [Figure 4](Figure_04.png) — Tableau de bord pfSense : version 2.6.0, session administrateur issue de 192.168.40.5 et avertissement sur le mot de ([page 11 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=11))
- [Figure 5](Figure_05.png) — Règles DMZ, première version : trois règles dont le refus final. ([page 12 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=12))
- [Figure 6](Figure_06.png) — Règles DMZ, version finale : web vers application (8080), journaux, DNS/NTP, « Deny all DMZ ». ([page 12 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=12))

[Retour au dossier du groupe](../../README.md)
