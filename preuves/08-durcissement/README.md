# Durcissement des systèmes Debian

Les captures associent les réglages de montage, SSH, sudo et auditd aux machines sur lesquelles ils ont été observés.

## Figures du rapport final

- [Figure 32](Figure_32.png) — VM1 : options de /tmp et /dev/shm corrigées. ([page 23 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=23))
- [Figure 33](Figure_33.png) — VM2 : options de /tmp et /dev/shm corrigées. ([page 24 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=24))
- [Figure 34](Figure_34.png) — VM3 : vérification de l’option noexec sur /dev/shm (contrôle 33017) et validation de fstab. ([page 24 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=24))
- [Figure 35](Figure_35.png) — VM3 : /tmp monté en tmpfs avec nosuid, nodev et noexec. ([page 24 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=24))
- [Figure 36](Figure_36.png) — Contrôle 33010 (/tmp est une partition séparée) : réussi sur VM3. ([page 25 du rapport](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=25))

La capture longue de la figure 52 regroupe les quatre extraits des figures 52 à 55.

[Retour au dossier du groupe](../../README.md)
