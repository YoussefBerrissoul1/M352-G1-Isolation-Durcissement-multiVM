# Vérifier la maquette existante

Prérequis : disposer des six VM VirtualBox du groupe et des accès remis séparément. Vérifier les interfaces dans [le plan réseau](../architecture/plan-adressage.md).

1. Démarrer VM0 pfSense, puis VM5 Wazuh et VM4 bastion. Démarrer VM3, VM2 et VM1.
2. Depuis le bastion, ouvrir une session SSH vers VM1 puis VM2 avec le compte de la maquette. Vérifier le nom de la machine.
3. Depuis le bastion, lancer `nc -vz -w 3 192.168.10.10 80` puis `ping -c 2 192.168.30.10`. Le premier test doit expirer, le second doit recevoir des réponses.
4. Sur les VM Debian, vérifier la synchronisation avec `timedatectl timesync-status`. Sur VM3, afficher les règles chargées avec `sudo auditctl -l`.
5. Ouvrir le tableau de bord Wazuh et vérifier les trois agents actifs. Comparer les derniers scores CIS aux valeurs documentées pour VM1, VM2 et VM3 : 50 %, 50 % et 64 %.
6. Depuis l’hôte, vérifier la page Nginx sur `http://127.0.0.1:8081` lorsque la redirection VirtualBox du groupe est active.

Cette procédure reprend les tests du rapport. Le groupe doit la rejouer sur sa maquette avant le dépôt final.
