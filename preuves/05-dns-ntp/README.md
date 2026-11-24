# Résolution DNS et synchronisation NTP

Le journal pfSense permet de repérer le défaut DNS initial. Les relevés des trois serveurs documentent la correction.

## Figures du rapport final

- [Figure 19](Figure_19.png) — Journal du pare-feu avant correction : requêtes DNS parasites bloquées par « Deny all » DMZ, APP et BDD. ([page 17 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=17))
- [Figure 20](Figure_20.png) — VM1 : synchronisation NTP sur pfSense et résolution DNS via la passerelle. ([page 18 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=18))
- [Figure 21](Figure_21.png) — VM2 : synchronisation de l’heure et résolution DNS. ([page 18 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=18))
- [Figure 22](Figure_22.png) — VM3 : synchronisation de l’heure et résolution DNS. ([page 18 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=18))

Les fichiers dont le nom commence par « Fig » suivi directement de deux chiffres correspondent à la version préparatoire. Les références ci-dessus suivent la numérotation finale.

[Retour au dossier du groupe](../../README.md)
