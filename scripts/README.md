# Vérifications depuis le bastion

<sub>[Accueil](../) › Vérifications depuis le bastion</sub>

Le groupe dispose de captures historiques. Le script [verifier-isolation.sh](verifier-isolation.sh) a été rédigé après le projet pour faciliter une nouvelle vérification. Il vise uniquement VM1 et VM3 et ne modifie aucune règle.

## Exécution sur VM4

Sur le bastion Debian VM4, avec netcat-openbsd et iputils-ping installés, lancer depuis la racine du dépôt :

```sh
sh scripts/verifier-isolation.sh
```

## Interpréter le résultat

Le script vérifie l’ouverture TCP du port SSH de VM1, l’absence de connexion HTTP depuis VM4 et la réponse ICMP de VM3. Un échec HTTP seul peut aussi provenir d’un service arrêté ou d’un défaut réseau. Pour confirmer le filtrage, vérifier la disponibilité de Nginx depuis l’hôte et rechercher le refus correspondant dans pfSense. Une session SSH authentifiée se vérifie séparément.

Code de sortie 0 si les observations réseau correspondent aux attentes, 1 en cas d’écart, 2 si un outil manque. La syntaxe a été contrôlée. L’exécution sur une maquette reconstruite reste à effectuer.

## Test de référence

![Figure 45](../preuves/10-tests-isolation/Figure_45.png)

---

<div align="center">

[Accueil](../) · [Architecture](../architecture/) · [Configurations](../configs/) · [Preuves](../preuves/) · [Reproduction](../reproduction/PROCEDURE.md) · **Scripts** · [Rapport](../rapport/) · [Soutenance](../presentation/)

</div>
