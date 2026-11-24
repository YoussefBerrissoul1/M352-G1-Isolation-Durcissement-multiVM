# Résolution DNS et synchronisation NTP

Le journal pfSense permet de repérer le défaut DNS initial. Les relevés des trois serveurs documentent la correction.

| Capture | Ce que montre la figure | Rapport |
|---|---|---:|
| [Figure 19](Figure_19.png) | Journal du pare-feu avant correction : requêtes DNS parasites bloquées par « Deny all » DMZ, APP et BDD. | [p. 17](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=17) |
| [Figure 20](Figure_20.png) | VM1 : synchronisation NTP sur pfSense et résolution DNS via la passerelle. | [p. 18](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=18) |
| [Figure 21](Figure_21.png) | VM2 : synchronisation de l’heure et résolution DNS. | [p. 18](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=18) |
| [Figure 22](Figure_22.png) | VM3 : synchronisation de l’heure et résolution DNS. | [p. 18](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=18) |

Les références du tableau suivent la numérotation du rapport final. Les fichiers préfixés par `Fig` et deux chiffres proviennent de la version préparatoire.


---

[Accueil du projet](../../README.md)
