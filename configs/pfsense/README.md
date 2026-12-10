# Filtrage et NAT pfSense

<sub>[Accueil](../../) › [Configurations](../) › Filtrage et NAT pfSense</sub>

[Ouvrir la politique de flux](regles.csv). Ce tableau reconstitue la politique à partir des écrans et peut servir à ressaisir les règles dans une nouvelle maquette. Le format CSV sert à la lecture humaine.

## Reconstituer les règles

1. Associer WAN, DMZ, APP, BDD et ADMIN aux interfaces du [plan d’adressage](../../architecture/plan-adressage.md). Vérifier l’affectation avec [Figure 2](../../preuves/02-pfsense-segmentation-regles/Figure_02.png).
2. Recréer les alias SSH_TARGETS (VM1, VM2 et VM3), INFRA_PORTS et SOC_PORTS. Vérifier leurs valeurs avec [Figure 14](../../preuves/04-bastion-acces-ssh/Figure_14.png) et [Figure 17](../../preuves/02-pfsense-segmentation-regles/Figure_17.png).
3. Sur chaque interface source, placer les autorisations documentées avant le refus final. Comparer DMZ, APP, BDD et ADMIN avec [Figure 6](../../preuves/02-pfsense-segmentation-regles/Figure_06.png), [Figure 8](../../preuves/02-pfsense-segmentation-regles/Figure_08.png), [Figure 10](../../preuves/02-pfsense-segmentation-regles/Figure_10.png) et [Figure 13](../../preuves/04-bastion-acces-ssh/Figure_13.png). Conserver un accès console pendant la configuration.
4. Reconstituer les redirections HTTP et HTTPS vers VM1 d’après [Figure 12](../../preuves/03-nat-publication/Figure_12.png). La page Nginx a été observée depuis l’hôte via une redirection locale ([Figure 46](../../preuves/03-nat-publication/Figure_46.png)). La portée depuis le WAN reste à tester.

## Règles DMZ observées

![Figure 6](../../preuves/02-pfsense-segmentation-regles/Figure_06.png)

---

<div align="center">

[Accueil](../../) · [Architecture](../../architecture/) · **Configurations** · [Preuves](../../preuves/) · [Reproduction](../../reproduction/PROCEDURE.md) · [Scripts](../../scripts/) · [Rapport](../../rapport/) · [Soutenance](../../presentation/)

</div>
