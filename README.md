# Isolation et durcissement d’un environnement multi-VM

![pfSense · 4 zones](architecture/zones.svg) ![Debian 12](architecture/debian.svg) ![Wazuh · 3 agents](architecture/agents.svg) ![10 tests documentés](architecture/tests.svg)

**ENSIASD · Module M352 · Groupe G1 · Sujet 2 · TP A · 2026–2027**

Comment limiter les communications entre un serveur web, une application et une base de données tout en conservant un accès d’administration et une supervision centralisée ? La maquette du groupe répartit ces services entre quatre zones filtrées par pfSense. Un bastion assure les accès SSH et Wazuh supervise les trois serveurs Debian.

## Résultats observés

Depuis le bastion, la session SSH vers le serveur web aboutit, la connexion HTTP vers ce même serveur expire et le ping vers la base de données reçoit une réponse. La [capture du test d’isolation](preuves/10-tests-isolation/Figure_45.png) rassemble ces trois observations.

| Conformité CIS Debian 12 | Avant | Après |
|---|---:|---:|
| VM1 · Web | 43 % | 50 % |
| VM2 · Application | 44 % | 50 % |
| VM3 · Base de données | 44 % | 64 % |

## Dossier technique et soutenance

| Document | Utilisation |
|---|---|
| [Rapport final](rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf) | Lire les choix d’architecture, les risques, les contrôles et leurs limites. |
| [Schéma final](architecture/architecture-finale.png) | Situer les six VM et retrouver le [plan d’adressage](architecture/plan-adressage.md) et la [matrice des flux](architecture/matrice-flux.md). |
| [Configurations](configs/README.md) | Retrouver les réglages pfSense, Debian et Wazuh reconstitués à partir des captures. |
| [Preuves](preuves/) | Consulter les captures classées par thème et par numéro de figure. |
| [Procédure de reproduction](reproduction/PROCEDURE.md) | Suivre la reconstruction et consulter les dix tests T1 à T10. |
| [Script de vérification](scripts/README.md) | Préparer les contrôles réseau à rejouer depuis le bastion. |
| [Présentation](presentation/) | Emplacement réservé au PowerPoint et à son export PDF. |

Les résultats proviennent de la maquette décrite dans le rapport. Les VM d’origine étant indisponibles, la procédure reconstituée et le script restent à valider sur une nouvelle installation.

## Équipe du projet

**Coordinateur** — Youssef BERRISSOUL  
**Membres** — Hiba AHGROUCH, Amine EL HARRAB, Fatima Ezzahra EL HASNAOUI, Zakia ELWAFIK et Ayoub ENNAIR.
