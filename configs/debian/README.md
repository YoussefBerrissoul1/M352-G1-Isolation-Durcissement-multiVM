# Durcissement Debian 12

<sub>[Accueil](../../) › [Configurations](../) › Durcissement Debian 12</sub>

## Contrôles par machine

| Machine | Réglage documenté | Vérification |
|---|---|---|
| VM1 et VM2 | Options de montage de /tmp et /dev/shm | [Figure 32](../../preuves/08-durcissement/Figure_32.png) et [Figure 33](../../preuves/08-durcissement/Figure_33.png) |
| VM3 | /tmp sur tmpfs avec nosuid, nodev et noexec ; noexec sur /dev/shm | [Figure 34](../../preuves/08-durcissement/Figure_34.png) et [Figure 35](../../preuves/08-durcissement/Figure_35.png) |
| VM2 | Durcissement SSH et paramètres noyau | [Figure 39](../../preuves/08-durcissement/Figure_39.png) |
| VM3 | Journalisation sudo et chargement de règles auditd | [Figure 40](../../preuves/08-durcissement/Figure_40.png), [Figure 42](../../preuves/08-durcissement/Figure_42.png) et [Figure 43](../../preuves/08-durcissement/Figure_43.png) |

## Configuration SSH de VM2

[L’extrait OpenSSH](99-hardening-sshd.conf) reprend les neuf directives indiquées dans le rapport pour VM2. Le chemin décrit sur la VM est `/etc/ssh/sshd_config.d/99-hardening.conf`. En cas de reconstruction, conserver la console ouverte, valider avec `sudo sshd -t` et contrôler les valeurs effectives avec `sudo sshd -T` avant tout rechargement.

## Vérifications sur Debian

Pour les montages, lire les options avec `findmnt -T /tmp` et `findmnt -T /dev/shm`. Sur VM3, `sudo auditctl -l` permet de vérifier les règles actives. La persistance après redémarrage reste à confirmer.

**Preuve historique du chargement des règles sur VM3**

![Figure 43](../../preuves/08-durcissement/Figure_43.png)

---

<div align="center">

[Accueil](../../) · [Architecture](../../architecture/) · **Configurations** · [Preuves](../../preuves/) · [Reproduction](../../reproduction/PROCEDURE.md) · [Scripts](../../scripts/) · [Rapport](../../rapport/) · [Soutenance](../../presentation/)

</div>
