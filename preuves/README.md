# Dossier de preuves

<sub>[Accueil](../) › Dossier de preuves</sub>

Les captures sont classées dans l’ordre du rapport final, du réseau vers le système puis vers la mesure. Chaque dossier contient un tableau qui relie la figure à sa description et à sa page dans le rapport.

| Dossier | Thème | Figures du rapport | Fichiers |
|---|---|---|---:|
| [01-architecture](01-architecture/) | Topologie de la maquette | 1 | 2 |
| [02-pfsense-segmentation-regles](02-pfsense-segmentation-regles/) | Segmentation et filtrage pfSense | 2, 3, 4, 5, 6, 7, 8, 9, 10, 17, 18 | 12 |
| [03-nat-publication](03-nat-publication/) | Publication du serveur web | 11, 12, 46 | 4 |
| [04-bastion-acces-ssh](04-bastion-acces-ssh/) | Administration par le bastion | 13, 14, 15, 16, 51 | 6 |
| [05-dns-ntp](05-dns-ntp/) | Résolution DNS et synchronisation NTP | 19, 20, 21, 22 | 5 |
| [06-wazuh-supervision](06-wazuh-supervision/) | Supervision des trois serveurs | 23, 24, 25, 26, 27, 28 | 6 |
| [07-cis-avant](07-cis-avant/) | Conformité CIS initiale | 29, 30, 31 | 3 |
| [08-durcissement](08-durcissement/) | Durcissement des systèmes Debian | 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 52 | 13 |
| [09-cis-apres](09-cis-apres/) | Conformité CIS après durcissement | 47, 48, 49, 50 | 4 |
| [10-tests-isolation](10-tests-isolation/) | Vérifications depuis le bastion | 45 | 1 |
| [11-sauvegarde](11-sauvegarde/) | Instantané du bastion | 44 | 1 |

Les fichiers nommés `Figure_NN` suivent la numérotation du rapport final. Les fichiers nommés `FigNN` sont les captures d’origine de la version préparatoire, conservées pour la traçabilité.

## Parcours conseillé

1. **Réseau** : [topologie](01-architecture/), [règles pfSense](02-pfsense-segmentation-regles/), [NAT](03-nat-publication/), [bastion](04-bastion-acces-ssh/), [DNS et NTP](05-dns-ntp/)
2. **Supervision et système** : [Wazuh](06-wazuh-supervision/), [CIS avant](07-cis-avant/), [durcissement](08-durcissement/), [CIS après](09-cis-apres/)
3. **Validation** : [tests depuis le bastion](10-tests-isolation/), [sauvegarde](11-sauvegarde/)

---

<div align="center">

[Accueil](../) · [Architecture](../architecture/) · [Configurations](../configs/) · **Preuves** · [Reproduction](../reproduction/PROCEDURE.md) · [Scripts](../scripts/) · [Rapport](../rapport/) · [Soutenance](../presentation/)

</div>
