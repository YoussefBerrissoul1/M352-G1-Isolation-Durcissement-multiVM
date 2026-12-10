<a id="top"></a>

<div align="center">

# Isolation et durcissement d’un environnement multi-VM

**Six machines virtuelles, quatre zones filtrées par pfSense, un bastion SSH, une supervision Wazuh et des audits CIS Debian 12 mesurés avant et après durcissement.**

ENSIASD · Université Ibn Zohr · Module M352 *Sécurité de la virtualisation et du Cloud Computing* · Groupe G1 · Sujet 2 · TP A · 2026–2027

![pfSense · 4 zones](architecture/zones.svg) ![Debian 12](architecture/debian.svg) ![Wazuh · 3 agents](architecture/agents.svg) ![10 tests documentés](architecture/tests.svg)

<p>
<img src="https://img.shields.io/badge/VirtualBox-6_VM-183A61?style=for-the-badge&logo=virtualbox&logoColor=white" alt="VirtualBox">
<img src="https://img.shields.io/badge/pfSense_CE-2.6.0-212121?style=for-the-badge&logo=pfsense&logoColor=white" alt="pfSense">
<img src="https://img.shields.io/badge/Debian-12-A81D33?style=for-the-badge&logo=debian&logoColor=white" alt="Debian 12">
<img src="https://img.shields.io/badge/Wazuh-4.14.8-3D82F1?style=for-the-badge&logo=wazuh&logoColor=white" alt="Wazuh">
<img src="https://img.shields.io/badge/Nginx-DMZ-009639?style=for-the-badge&logo=nginx&logoColor=white" alt="Nginx">
<img src="https://img.shields.io/badge/CIS_Debian_12-v1.1.0-0B5394?style=for-the-badge&logo=cisecurity&logoColor=white" alt="CIS">
</p>

<a href="rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf"><img src="https://img.shields.io/badge/Rapport_final-PDF_·_36_pages-B30B00?style=flat-square" alt="Rapport final"></a>
<a href="presentation/"><img src="https://img.shields.io/badge/Soutenance-14_diapositives-1E40AF?style=flat-square" alt="Soutenance"></a>
<a href="preuves/"><img src="https://img.shields.io/badge/Preuves-57_captures-0F766E?style=flat-square" alt="Preuves"></a>
<a href="reproduction/PROCEDURE.md"><img src="https://img.shields.io/badge/Contrôles-T1_à_T10-6D28D9?style=flat-square" alt="Contrôles"></a>

[Architecture](#architecture) · [Mesures](#mesures-de-sécurité) · [Résultats](#résultats) · [Preuves](#preuves) · [Reproduire](#lire-ou-reproduire-le-projet) · [Équipe](#équipe)

</div>

---

## Sommaire

- [Le problème](#le-problème)
- [Architecture](#architecture)
- [Mesures de sécurité](#mesures-de-sécurité)
- [Résultats](#résultats)
- [Preuves](#preuves)
- [Organisation du dépôt](#organisation-du-dépôt)
- [Lire ou reproduire le projet](#lire-ou-reproduire-le-projet)
- [Limites connues](#limites-connues)
- [Équipe](#équipe)

## Le problème

> **Si le serveur web est compromis, la base de données est-elle exposée ?**

Par défaut, des VM placées sur un même réseau virtuel communiquent librement : un attaquant qui prend pied sur le serveur web peut rebondir directement vers la base de données. Le projet cherche à limiter les communications au strict nécessaire, à réduire la surface d’attaque de chaque VM et à rendre une compromission visible avant qu’elle ne se propage.

| Sous-question | Réponse apportée |
|---|---|
| **Isolation** · comment empêcher la zone exposée d’atteindre les ressources sensibles ? | Une interface pfSense par zone, chaque flux inter-zones passe par le filtrage. |
| **Contrôle des flux** · quels flux garder, comment refuser le reste ? | Liste blanche issue d’une matrice de flux, règle « Deny all » journalisée en fin de chaque zone. |
| **Durcissement** · comment réduire et mesurer la surface d’attaque ? | Corrections CIS Debian 12 évaluées par le module de conformité de Wazuh. |
| **Traçabilité** · comment administrer et superviser de façon contrôlée ? | Bastion SSH unique en zone ADMIN, trois agents Wazuh vers VM5, auditd. |

<div align="right"><a href="#top">Retour en haut</a></div>

## Architecture

<div align="center">

![Topologie finale de la maquette](architecture/architecture-finale.png)

</div>

<details open>
<summary><b>Flux autorisés et refusés</b></summary>

```mermaid
flowchart TB
    WAN(["WAN · NAT VirtualBox"]) -->|"NAT TCP 80 / 443 → VM1"| FW{{"VM0 · pfSense<br/>filtrage et routage entre zones"}}

    FW --- DMZ & APP & BDD & ADMIN

    subgraph DMZ["DMZ · 192.168.10.0/24"]
        VM1["VM1 · Web Nginx<br/>192.168.10.10"]
    end
    subgraph APP["APP · 192.168.20.0/24"]
        VM2["VM2 · Application<br/>192.168.20.10"]
    end
    subgraph BDD["BDD · 192.168.30.0/24"]
        VM3[("VM3 · Base de données<br/>192.168.30.10")]
    end
    subgraph ADMIN["ADMIN · 192.168.40.0/24"]
        VM4["VM4 · Bastion SSH<br/>192.168.40.5"]
        VM5["VM5 · Wazuh<br/>192.168.40.10"]
    end

    VM1 ==>|"① TCP 8080"| VM2
    VM2 ==>|"② TCP 5432"| VM3
    VM1 -.-x|"③ accès direct refusé"| VM3

    classDef zone fill:#f5f8ff,stroke:#1e40af,stroke-width:1px,color:#0f172a
    classDef fw fill:#1e40af,stroke:#1e3a8a,color:#ffffff
    classDef admin fill:#f0fdf4,stroke:#15803d,color:#0f172a
    class DMZ,APP,BDD zone
    class ADMIN admin
    class FW fw
```

</details>

| Zone | Interface | Réseau | Machines |
|---|---|---|---|
| WAN | em0 | NAT VirtualBox | VM0 pfSense |
| DMZ | em1 | `192.168.10.0/24` | VM1 web Nginx `192.168.10.10` |
| APP | em2 | `192.168.20.0/24` | VM2 application `192.168.20.10` |
| BDD | em3 | `192.168.30.0/24` | VM3 base de données `192.168.30.10` |
| ADMIN | em4 | `192.168.40.0/24` | VM4 bastion `192.168.40.5` · VM5 Wazuh `192.168.40.10` |

Détails : [page Architecture](architecture/) · [plan d’adressage](architecture/plan-adressage.md) · [matrice des flux](architecture/matrice-flux.md) · [architecture V0](architecture/architecture-v0.png)

<div align="right"><a href="#top">Retour en haut</a></div>

## Mesures de sécurité

| Domaine | Mesure | Où la retrouver |
|---|---|---|
| Segmentation | Quatre zones sur des interfaces pfSense distinctes, règles par alias (`SSH_TARGETS`, `SOC_PORTS`, `INFRA_PORTS`), « Deny all » final par zone | [configs/pfsense](configs/pfsense/) · [preuves 02](preuves/02-pfsense-segmentation-regles/) |
| Publication | Seul VM1 est publié, NAT WAN TCP 80 et 443 | [preuves 03](preuves/03-nat-publication/) |
| Administration | Bastion VM4 unique, rebond SSH (`ssh -J`), règles ADMIN par défaut désactivées | [preuves 04](preuves/04-bastion-acces-ssh/) |
| Services d’infrastructure | DNS et NTP via la passerelle pfSense, corrigés après lecture du journal du pare-feu | [preuves 05](preuves/05-dns-ntp/) |
| Supervision | Manager Wazuh sur VM5, trois agents enrôlés | [configs/wazuh](configs/wazuh/) · [preuves 06](preuves/06-wazuh-supervision/) |
| Durcissement Debian | `/tmp` et `/dev/shm` en `nodev,nosuid,noexec`, sysctl réseau, SSH (`PermitRootLogin no`, `MaxAuthTries 3`), journal sudo, règles auditd, arrêt de services inutiles | [configs/debian](configs/debian/) · [preuves 08](preuves/08-durcissement/) |
| Sauvegarde | Instantané VirtualBox du bastion avant durcissement | [preuves 11](preuves/11-sauvegarde/) |

<div align="right"><a href="#top">Retour en haut</a></div>

## Résultats

### Isolation vérifiée depuis le bastion

| Test | Attendu | Observé |
|---|---|---|
| SSH VM4 → VM1 | Autorisé | Conforme : Session ouverte, invite `vm1-web` |
| TCP 80 VM4 → VM1 | Bloqué | Conforme : Délai dépassé (refus silencieux) |
| ICMP VM4 → VM3 | Autorisé par la règle ICMP | Conforme : 2 paquets sur 2 |

Les dix contrôles T1 à T10 et leurs preuves sont listés dans la [procédure de reproduction](reproduction/PROCEDURE.md#contrôles-t1-à-t10).

### Conformité CIS Debian 12 v1.1.0 (Wazuh, 207 contrôles)

| Machine | Avant | Après | Gain | Contrôles réussis après |
|---|---:|---:|---:|---:|
| VM1 · Web | 43 % | **50 %** | +7 pts | 95 / 189 |
| VM2 · Application | 44 % | **50 %** | +6 pts | 96 / 189 |
| VM3 · Base de données | 44 % | **64 %** | **+20 pts** | 121 / 189 |

[Graphique avant/après du rapport (figure 47)](preuves/09-cis-apres/Figure_47.png). Le score rapporte les contrôles réussis aux contrôles applicables (189 sur 207). La démarche suit une boucle **mesurer → corriger → remesurer**.

<div align="right"><a href="#top">Retour en haut</a></div>

## Preuves

Le dossier [`preuves/`](preuves/) contient 57 captures classées par thème, chacune reliée à sa page du rapport. Chaque dossier se parcourt avec des liens précédent / suivant.

| Isolation | Supervision | Conformité |
|:---:|:---:|:---:|
| [![Tests depuis le bastion](preuves/10-tests-isolation/Figure_45.png)](preuves/10-tests-isolation/) | [![Trois agents Wazuh actifs](preuves/06-wazuh-supervision/Figure_27.png)](preuves/06-wazuh-supervision/) | [![Scores CIS avant et après](preuves/09-cis-apres/Figure_47.png)](preuves/09-cis-apres/) |
| SSH autorisé, port 80 bloqué, ICMP autorisé | vm1-web, vm2-app, vm3-bdd | Scores et contrôles en échec avant/après |

| Dossier | Thème | Figures |
|---|---|---|
| [01-architecture](preuves/01-architecture/) | Topologie | 1 |
| [02-pfsense-segmentation-regles](preuves/02-pfsense-segmentation-regles/) | Interfaces, règles par zone, alias | 2 à 10, 17, 18 |
| [03-nat-publication](preuves/03-nat-publication/) | NAT WAN et page Nginx | 11, 12, 46 |
| [04-bastion-acces-ssh](preuves/04-bastion-acces-ssh/) | Règles ADMIN, `SSH_TARGETS`, rebond SSH | 13 à 16, 51 |
| [05-dns-ntp](preuves/05-dns-ntp/) | Journal du pare-feu, DNS et NTP | 19 à 22 |
| [06-wazuh-supervision](preuves/06-wazuh-supervision/) | Manager, enrôlement, services | 23 à 28 |
| [07-cis-avant](preuves/07-cis-avant/) | Audits initiaux | 29 à 31 |
| [08-durcissement](preuves/08-durcissement/) | Montages, SSH, sudo, auditd | 32 à 43, 52 |
| [09-cis-apres](preuves/09-cis-apres/) | Audits finaux | 47 à 50 |
| [10-tests-isolation](preuves/10-tests-isolation/) | Tests depuis le bastion | 45 |
| [11-sauvegarde](preuves/11-sauvegarde/) | Instantané avant durcissement | 44 |

<div align="right"><a href="#top">Retour en haut</a></div>

## Organisation du dépôt

```text
.
├── rapport/            Rapport final (PDF, 36 pages)
├── presentation/       Support de soutenance (PPTX + PDF), déroulé et aperçu
├── architecture/       Schémas, plan d’adressage, matrice des flux
├── configs/
│   ├── pfsense/        Règles de filtrage reconstituées (CSV)
│   ├── debian/         Fragment sshd durci
│   └── wazuh/          Inventaire des agents
├── preuves/            Captures classées par thème (01 à 11)
├── reproduction/       Procédure de reconstruction et contrôles T1 à T10
└── scripts/            Script de vérification à lancer depuis le bastion
```

<div align="right"><a href="#top">Retour en haut</a></div>

## Lire ou reproduire le projet

| Vous avez… | Commencez par |
|---|---|
| 5 minutes | Ce README puis la [présentation](presentation/Presentation_M352_G1.pdf) |
| 30 minutes | Le [rapport final](rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf) : architecture (§ 4), risques (§ 5), mesures (§ 6), tests (§ 7) |
| Un laboratoire VirtualBox | La [procédure de reproduction](reproduction/PROCEDURE.md), les [configurations](configs/README.md) et le [script de vérification](scripts/README.md) |

```sh
# Depuis le bastion VM4, à la racine du dépôt
sh scripts/verifier-isolation.sh
```

<div align="right"><a href="#top">Retour en haut</a></div>

## Limites connues

Le rapport distingue ce qui est démontré de ce qui reste à faire :

- la publication de Nginx a été observée depuis l’hôte (`127.0.0.1:8081`), pas encore depuis le WAN ;
- aucun scan de ports avant/après ni alerte Wazuh déclenchée n’est démontré ;
- les règles auditd de VM3 étaient chargées au moment du test, leur persistance après redémarrage reste à vérifier ;
- le bastion et pfSense ne sont pas durcis (mot de passe `admin` par défaut signalé par pfSense) et la règle ICMP du bastion autorise toutes les destinations ;
- les VM d’origine ne sont plus disponibles : la procédure et le script, rédigés ensuite, n’ont pas été rejoués sur une nouvelle maquette.

<div align="right"><a href="#top">Retour en haut</a></div>

## Équipe

| Rôle | Membres |
|---|---|
| Coordinateur | **Youssef BERRISSOUL** |
| Membres | Hiba AHGROUCH · Amine EL HARRAB · Fatima Ezzahra EL HASNAOUI · Zakia ELWAFIK · Ayoub ENNAIR |
| Encadrant | Pr. Mohamed Amine AGALIT |

---

<div align="center">

**Accueil** · [Architecture](architecture/) · [Configurations](configs/) · [Preuves](preuves/) · [Reproduction](reproduction/PROCEDURE.md) · [Scripts](scripts/) · [Rapport](rapport/) · [Soutenance](presentation/)

<sub>Projet académique réalisé à l’École Nationale Supérieure de l’Intelligence Artificielle et des Sciences des Données (ENSIASD), Taroudant · 2026–2027</sub>

</div>
