# Présentation de soutenance

<sub>[Accueil](../) › Présentation de soutenance</sub>

[![Ouvrir le PDF](https://img.shields.io/badge/Support-PDF-b30b00?style=for-the-badge&logo=adobeacrobatreader&logoColor=white)](Presentation_M352_G1.pdf)
[![Télécharger le PowerPoint](https://img.shields.io/badge/Support-PowerPoint-b7472a?style=for-the-badge&logo=microsoftpowerpoint&logoColor=white)](Presentation_M352_G1.pptx)
![14 diapositives](https://img.shields.io/badge/Diapositives-14-1e40af?style=for-the-badge)
![Durée](https://img.shields.io/badge/Dur%C3%A9e-%E2%89%88%2013%20min-1e40af?style=for-the-badge)

[![Couverture de la présentation](couverture.png)](Presentation_M352_G1.pdf)

| Fichier | Contenu |
|---|---|
| [`Presentation_M352_G1.pptx`](Presentation_M352_G1.pptx) | Version modifiable, avec transitions, animations et notes de l’orateur pour chaque diapositive. |
| [`Presentation_M352_G1.pdf`](Presentation_M352_G1.pdf) | Export PDF de la même version, lisible sans PowerPoint. |
| [`apercu-diapositives.png`](apercu-diapositives.png) | Planche des 14 diapositives. |

## Déroulé

Le support suit le fil du rapport : une question (« si le Web tombe, la base est-elle exposée ? »), l’architecture qui y répond, les preuves, puis les mesures CIS.

| # | Partie | Diapositive | Preuve affichée | Rapport |
|---:|---|---|---|---|
| 1 | — | Titre, équipe et encadrant | — | — |
| 2 | — | Plan en quatre parties | — | — |
| 3 | Problème | Scénario de mouvement latéral Web → BDD | Schéma | § 5.1 |
| 4 | Problème | Six VM, quatre zones séparées par pfSense | Schéma | § 4.2 |
| 5 | Problème | Registre des risques : R1, R3, R4, R6 et risque résiduel | Tableau | § 5.2 |
| 6 | Segmentation | Deux flux autorisés, accès direct refusé | [Figure 6](../preuves/02-pfsense-segmentation-regles/Figure_06.png) | § 6.2 |
| 7 | Segmentation | Administration par le bastion VM4 | [Figure 14](../preuves/04-bastion-acces-ssh/Figure_14.png), [Figure 15](../preuves/04-bastion-acces-ssh/Figure_15.png) | § 6.4 |
| 8 | Durcissement | `noexec` sur `/tmp` (VM3), `PermitRootLogin no` (VM2) | [Figure 35](../preuves/08-durcissement/Figure_35.png), [Figure 39](../preuves/08-durcissement/Figure_39.png) | § 6.7 |
| 9 | Durcissement | auditd : « No rules » puis règles chargées | [Figure 42](../preuves/08-durcissement/Figure_42.png), [Figure 43](../preuves/08-durcissement/Figure_43.png) | § 6.7 |
| 10 | Durcissement | Trois agents Wazuh actifs, un point de collecte | [Figure 27](../preuves/06-wazuh-supervision/Figure_27.png) | § 6.6 |
| 11 | Résultats | Trois tests depuis le bastion (SSH, TCP 80, ICMP) | [Figure 45](../preuves/10-tests-isolation/Figure_45.png) | § 7.2 |
| 12 | Résultats | Méthode d’audit CIS, exemple VM1 à 43 % | [Figure 29](../preuves/07-cis-avant/Figure_29.png) | § 6.7 |
| 13 | Résultats | Scores avant/après : +7, +6 et +20 points | [Figure 47](../preuves/09-cis-apres/Figure_47.png) | § 8.1 |
| 14 | Résultats | Conclusion, limites et suite | — | § 9 |

Les captures des diapositives sont des recadrages des figures du dossier [`preuves/`](../preuves/), sans retouche du contenu.

## Répartition de la parole

Les notes de l’orateur indiquent qui parle et combien de temps, pour un total d’environ 13 minutes.

| Membre | Diapositives | Temps prévu |
|---|---|---:|
| Membre 1 | 1, 3, 4 | ≈ 2 min 25 |
| Membre 2 | 2, 6, 7 | ≈ 2 min 15 |
| Membre 3 | 8, 9 | ≈ 1 min 55 |
| Membre 4 | 10, 11 | ≈ 2 min 05 |
| Membre 5 | 5, 12, 13 (début) | ≈ 2 min 20 |
| Membre 6 | 13 (fin), 14 | ≈ 1 min 50 |

## Aperçu

[![Planche des 14 diapositives](apercu-diapositives.png)](Presentation_M352_G1.pdf)

> L’export PDF et les aperçus ont été produits avec LibreOffice. La police Calibri y est remplacée par son équivalent métrique ; l’affichage dans PowerPoint reste la référence.

---

<div align="center">

[Accueil](../) · [Architecture](../architecture/) · [Configurations](../configs/) · [Preuves](../preuves/) · [Reproduction](../reproduction/PROCEDURE.md) · [Scripts](../scripts/) · [Rapport](../rapport/) · **Soutenance**

</div>
