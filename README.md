# Isolation et durcissement d’un environnement multi-VM

Projet G1, sujet 2, TP A · Module M352 · ENSIASD · 2026–2027

**Coordinateur** — Youssef BERRISSOUL  
**Équipe** — Hiba AHGROUCH, Amine EL HARRAB, Fatima Ezzahra EL HASNAOUI, Zakia ELWAFIK et Ayoub ENNAIR.

Le pare-feu pfSense sépare quatre zones. Le bastion porte les accès SSH et Wazuh supervise les trois VM applicatives. Après durcissement, leurs scores CIS Debian 12 atteignent respectivement 50 %, 50 % et 64 %.

| Livrable | Contenu |
|---|---|
| [Rapport final](rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf) | Architecture, mesures, tests et résultats |
| [Architecture finale](architecture/architecture-finale.png) | Topologie retenue, avec [plan d’adressage](architecture/plan-adressage.md) et [matrice des flux](architecture/matrice-flux.md) |
| [Preuves](preuves/) | Captures originales classées par thème et référencées selon les figures du rapport final |
| [Procédure](reproduction/PROCEDURE.md) | Reconstruction documentaire et dix tests reliés aux preuves |
| [Présentation](presentation/) | PowerPoint et export PDF à ajouter |
| [Configurations](configs/) et [scripts](scripts/) | Réglages reconstitués, inventaires et script de vérification à rejouer |
