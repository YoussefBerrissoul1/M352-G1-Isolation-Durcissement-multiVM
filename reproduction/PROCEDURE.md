# Reconstruire et vérifier la maquette M352

<sub>[Accueil](../) › Reconstruire et vérifier la maquette M352</sub>

**État des sources.** Les VM et les exports d’origine sont indisponibles. Les étapes suivantes sont une reconstruction documentaire. Les résultats ci-dessous proviennent du rapport final. Une nouvelle exécution reste à réaliser.

## Reconstruction de la maquette

1. Créer un laboratoire VirtualBox avec quatre réseaux internes distincts (DMZ, APP, BDD, ADMIN) et un WAN en NAT. Affecter à VM0 pfSense une interface par réseau. Utiliser la [topologie finale](../architecture/architecture-finale.png) et le [plan d’adressage](../architecture/plan-adressage.md).
2. Installer VM1 web/Nginx, VM2 application, VM3 BDD, VM4 bastion et VM5 Wazuh sur les zones prévues. Utiliser Debian 12 pour les machines Debian, des identifiants propres au nouveau laboratoire et les adresses consignées dans le plan. Le rapport mentionne pfSense CE 2.6.0 et Wazuh 4.14.8 comme versions historiques.
3. Reconstituer les [règles pfSense et le NAT](../configs/pfsense/). Configurer DNS et NTP des VM applicatives vers la passerelle pfSense de leur zone. Pour T10, documenter la redirection locale de l’hôte vers le service web.
4. Configurer le bastion pour administrer les VM par SSH, puis [le manager et les agents Wazuh](../configs/wazuh/). Vérifier la connectivité avant le premier audit CIS.
5. Relever les scores initiaux. Prendre un instantané avant le durcissement, appliquer les réglages documentés pour chaque machine dans [Debian](../configs/debian/), puis relancer l’évaluation CIS Debian 12. Les scores obtenus dépendent de l’état réel du système.
6. Exécuter les contrôles ci-dessous. Pour un nouveau relevé, consigner date, VM, résultat observé et capture. Les applications métier, les images de disques et les configurations intégrales ne sont pas disponibles ; les ports 8080 et 5432 décrivent la politique attendue.

## Contrôles T1 à T10

| Test | Point de contrôle | Action | Observation du rapport | Preuve |
|---|---|---|---|---|
| T1 | VM4 | Ouvrir une session SSH vers VM1 puis VM2 et vérifier `hostname`. | Session authentifiée sur chaque cible. | [Figure 15](../preuves/04-bastion-acces-ssh/Figure_15.png) |
| T2 | VM4 | Tester TCP 80 vers VM1 et corréler avec le pare-feu. | Délai dépassé observé. | [Figure 45](../preuves/10-tests-isolation/Figure_45.png) |
| T3 | VM4 | `ping -c 2 192.168.30.10` | Deux réponses observées. | [Figure 45](../preuves/10-tests-isolation/Figure_45.png) |
| T4 | pfSense | Consulter les refus horodatés et relever la zone source. | Requêtes DNS non prévues refusées. | [Figure 19](../preuves/05-dns-ntp/Figure_19.png) |
| T5 | VM1 à VM3 | `timedatectl timesync-status` et `getent hosts deb.debian.org` | Synchronisation et résolution via pfSense. | [Figure 20](../preuves/05-dns-ntp/Figure_20.png) |
| T6 | VM5 | Consulter la liste des agents. | Trois agents actifs. | [Figure 27](../preuves/06-wazuh-supervision/Figure_27.png) |
| T7 | VM5 | `sudo /var/ossec/bin/wazuh-control status` | Services de réception et analyse actifs. | [Figure 28](../preuves/06-wazuh-supervision/Figure_28.png) |
| T8 | Wazuh | Comparer les évaluations CIS avant et après sur chaque VM. | VM1 : 43→50 %, VM2 : 44→50 %, VM3 : 44→64 %. | [Figure 47](../preuves/09-cis-apres/Figure_47.png) |
| T9 | VM3 | `sudo auditctl -l` | Règles chargées dans la session observée. | [Figure 43](../preuves/08-durcissement/Figure_43.png) |
| T10 | Hôte | Ouvrir `http://127.0.0.1:8081` avec la redirection VirtualBox active. | Page Nginx servie localement. | [Figure 46](../preuves/03-nat-publication/Figure_46.png) |

## Portée des résultats

[Script de vérification depuis VM4](../scripts/README.md). T10 porte sur la redirection locale. La publication depuis le WAN et la persistance des règles auditd après redémarrage restent à vérifier.

---

<div align="center">

[Accueil](../) · [Architecture](../architecture/) · [Configurations](../configs/) · [Preuves](../preuves/) · **Reproduction** · [Scripts](../scripts/) · [Rapport](../rapport/) · [Soutenance](../presentation/)

</div>
