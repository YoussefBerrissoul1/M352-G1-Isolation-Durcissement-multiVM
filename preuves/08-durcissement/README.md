# Preuves du groupe G1

Numérotation du rapport final.

- [Figure 32](Figure_32.png) — VM1 : options de /tmp et /dev/shm corrigées. ([page 23 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=23))
- [Figure 33](Figure_33.png) — VM2 : options de /tmp et /dev/shm corrigées. ([page 24 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=24))
- [Figure 34](Figure_34.png) — VM3 : vérification de l’option noexec sur /dev/shm (contrôle 33017) et validation de fstab. ([page 24 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=24))
- [Figure 35](Figure_35.png) — VM3 : /tmp monté en tmpfs avec nosuid, nodev et noexec. ([page 24 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=24))
- [Figure 36](Figure_36.png) — Contrôle 33010 (/tmp est une partition séparée) : réussi sur VM3. ([page 25 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=25))
- [Figure 37](Figure_37.png) — VM1 après correction de /tmp et /dev/shm : 95 réussis, 94 échoués, 50 %. ([page 25 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=25))
- [Figure 38](Figure_38.png) — VM2 après correction de /tmp et /dev/shm : 50 %. ([page 25 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=25))
- [Figure 39](Figure_39.png) — VM2 : bloc de durcissement (permissions, paramètres du noyau, SSH, services inutiles). ([page 26 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=26))
- [Figure 40](Figure_40.png) — VM3 : configuration sudo (journal, délai) et vérification dans /var/log/sudo.log. ([page 27 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=27))
- [Figure 41](Figure_41.png) — Contrôle 33178 (le fichier journal de sudo existe) : réussi. ([page 27 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=27))
- [Figure 42](Figure_42.png) — VM3 : auditd fonctionne mais aucune règle d’audit n’est chargée. ([page 27 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=27))
- [Figure 43](Figure_43.png) — VM3 : règles auditd chargées (auditctl -l) puis redémarrage de l’agent Wazuh. ([page 28 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=28))
- [Figure 52](Figure_52.jpeg) — Audit CIS de VM3 (56 %), extrait 1 : scores et contrôles SSH et sudo. ([page 33 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=33))

La capture longue de la figure 52 regroupe les quatre extraits des figures 52 à 55.
