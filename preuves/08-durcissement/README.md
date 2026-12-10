# Durcissement des systèmes Debian

<sub>[Accueil](../../) › [Preuves](../) › Durcissement des systèmes Debian</sub>

Les captures associent les réglages de montage, SSH, sudo et auditd aux machines sur lesquelles ils ont été observés.

| Capture | Ce que montre la figure | Rapport |
|---|---|---:|
| [Figure 32](Figure_32.png) | VM1 : options de /tmp et /dev/shm corrigées. | [p. 23](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=23) |
| [Figure 33](Figure_33.png) | VM2 : options de /tmp et /dev/shm corrigées. | [p. 24](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=24) |
| [Figure 34](Figure_34.png) | VM3 : vérification de l’option noexec sur /dev/shm (contrôle 33017) et validation de fstab. | [p. 24](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=24) |
| [Figure 35](Figure_35.png) | VM3 : /tmp monté en tmpfs avec nosuid, nodev et noexec. | [p. 24](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=24) |
| [Figure 36](Figure_36.png) | Contrôle 33010 (/tmp est une partition séparée) : réussi sur VM3. | [p. 25](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=25) |
| [Figure 37](Figure_37.png) | VM1 après correction de /tmp et /dev/shm : 95 réussis, 94 échoués, 50 %. | [p. 25](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=25) |
| [Figure 38](Figure_38.png) | VM2 après correction de /tmp et /dev/shm : 50 %. | [p. 25](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=25) |
| [Figure 39](Figure_39.png) | VM2 : bloc de durcissement (permissions, paramètres du noyau, SSH, services inutiles). | [p. 26](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=26) |
| [Figure 40](Figure_40.png) | VM3 : configuration sudo (journal, délai) et vérification dans /var/log/sudo.log. | [p. 27](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=27) |
| [Figure 41](Figure_41.png) | Contrôle 33178 (le fichier journal de sudo existe) : réussi. | [p. 27](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=27) |
| [Figure 42](Figure_42.png) | VM3 : auditd fonctionne mais aucune règle d’audit n’est chargée. | [p. 27](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=27) |
| [Figure 43](Figure_43.png) | VM3 : règles auditd chargées (auditctl -l) puis redémarrage de l’agent Wazuh. | [p. 28](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=28) |
| [Figure 52](Figure_52.jpeg) | Capture intégrale de l’audit intermédiaire de VM3 (56 %). | [p. 33](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=33) |

Les figures 52 à 55, pages 33 à 36, détaillent quatre extraits de la même capture.


---

| [← Conformité CIS initiale](../07-cis-avant/) | [Index des preuves](../) | [Conformité CIS après durcissement →](../09-cis-apres/) |
|:---|:---:|---:|

<div align="center">

[Accueil](../../) · [Architecture](../../architecture/) · [Configurations](../../configs/) · **Preuves** · [Reproduction](../../reproduction/PROCEDURE.md) · [Scripts](../../scripts/) · [Rapport](../../rapport/) · [Soutenance](../../presentation/)

</div>
