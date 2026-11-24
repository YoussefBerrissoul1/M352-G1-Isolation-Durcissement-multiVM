#!/bin/sh
# Vérifications TCP et ICMP depuis VM4, uniquement sur les adresses du projet.
set -u
for outil in nc ping; do
    if ! command -v "$outil" >/dev/null 2>&1; then
        echo "Commande requise : $outil" >&2
        exit 2
    fi
done
resultat=0
if nc -z -w 3 192.168.10.10 22; then
    echo "VM1 : port SSH joignable."
else
    echo "VM1 : accès TCP au port 22 à vérifier."
    resultat=1
fi
if nc -z -w 3 192.168.10.10 80; then
    echo "VM1 : port HTTP joignable depuis le bastion, écart à examiner."
    resultat=1
else
    echo "VM1 : connexion HTTP non établie. Corréler avec les journaux pfSense et vérifier que Nginx fonctionne."
fi
if ping -c 2 -W 3 192.168.30.10; then
    echo "VM3 : réponse ICMP observée."
else
    echo "VM3 : absence de réponse ICMP, vérifier le chemin réseau."
    resultat=1
fi
exit "$resultat"
