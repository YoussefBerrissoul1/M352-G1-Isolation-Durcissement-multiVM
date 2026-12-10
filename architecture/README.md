# Architecture de la maquette

<sub>[Accueil](../) › Architecture de la maquette</sub>

Six machines virtuelles VirtualBox réparties dans quatre zones. Chaque zone est raccordée à une interface distincte de pfSense, de sorte que tout flux entre zones passe par le filtrage.

| Document | Contenu |
|---|---|
| [Topologie finale](architecture-finale.png) | Schéma des quatre zones, des six VM et des flux autorisés |
| [Architecture V0](architecture-v0.png) | Première version de l’architecture, décrite au § 4.1 du rapport |
| [Plan d’adressage](plan-adressage.md) | Interfaces pfSense, réseaux et adresses des machines |
| [Matrice des flux](matrice-flux.md) | Liste blanche des communications entre zones |

![Topologie finale](architecture-finale.png)

Pour aller plus loin : [règles pfSense reconstituées](../configs/pfsense/) · [captures de la segmentation](../preuves/02-pfsense-segmentation-regles/) · [rapport, § 4](../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=6)

---

<div align="center">

[Accueil](../) · **Architecture** · [Configurations](../configs/) · [Preuves](../preuves/) · [Reproduction](../reproduction/PROCEDURE.md) · [Scripts](../scripts/) · [Rapport](../rapport/) · [Soutenance](../presentation/)

</div>
