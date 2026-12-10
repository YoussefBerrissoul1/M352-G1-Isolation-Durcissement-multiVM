# Supervision Wazuh

<sub>[Accueil](../../) › [Configurations](../) › Supervision Wazuh</sub>

L’[inventaire](inventaire.csv) reprend les adresses du rapport. Le manager Wazuh 4.14.8 est hébergé sur VM5 dans ADMIN. VM1, VM2 et VM3 exécutent un agent. Le rapport décrit un agent envisagé sur le bastion.

## Enrôlement et vérification

Pour une reconstruction, configurer le manager sur le réseau ADMIN, installer les agents sur les trois VM Debian et les enrôler avec de nouveaux identifiants. Utiliser les alias et règles documentés dans [pfSense](../pfsense/). Vérifier les services du manager avec `sudo /var/ossec/bin/wazuh-control status`, puis rechercher les trois agents dans le tableau de bord.

## Éléments de preuve

| Observation historique | Preuve |
|---|---|
| Configuration réseau du manager | [Figure 23](../../preuves/06-wazuh-supervision/Figure_23.png) |
| Passage de zéro à trois agents actifs | [Figure 26](../../preuves/06-wazuh-supervision/Figure_26.png) et [Figure 27](../../preuves/06-wazuh-supervision/Figure_27.png) |
| Services du manager actifs | [Figure 28](../../preuves/06-wazuh-supervision/Figure_28.png) |
| Scores CIS finaux de 50 %, 50 % et 64 % | [Figure 48](../../preuves/09-cis-apres/Figure_48.png), [Figure 49](../../preuves/09-cis-apres/Figure_49.png) et [Figure 50](../../preuves/09-cis-apres/Figure_50.png) |

![Figure 27](../../preuves/06-wazuh-supervision/Figure_27.png)

Les captures établissent l’enrôlement historique. L’export ossec.conf, les clés d’enrôlement et une démonstration d’alerte ne sont pas fournis.

---

<div align="center">

[Accueil](../../) · [Architecture](../../architecture/) · **Configurations** · [Preuves](../../preuves/) · [Reproduction](../../reproduction/PROCEDURE.md) · [Scripts](../../scripts/) · [Rapport](../../rapport/) · [Soutenance](../../presentation/)

</div>
