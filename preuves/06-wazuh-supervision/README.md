# Supervision des trois serveurs

<sub>[Accueil](../../) › [Preuves](../) › Supervision des trois serveurs</sub>

Comparer le tableau de bord avant et après enrôlement, puis vérifier les services actifs sur VM5.

| Capture | Ce que montre la figure | Rapport |
|---|---|---:|
| [Figure 23](Figure_23.png) | VM5 : configuration réseau statique 192.168.40.10/24 (DHCP désactivé) et rechargement de la configuration. | [p. 19](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=19) |
| [Figure 24](Figure_24.png) | Liaison VM4 et VM5 : même adresse MAC 08:00:27:28:28:e2 vue depuis les deux machines. | [p. 19](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=19) |
| [Figure 25](Figure_25.png) | Copie du paquet de l’agent Wazuh depuis le bastion vers VM1, VM2 et VM3. | [p. 19](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=19) |
| [Figure 26](Figure_26.png) | Wazuh, état initial : aucun agent enregistré. | [p. 20](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=20) |
| [Figure 27](Figure_27.png) | Wazuh, trois agents actifs : vm1-web, vm2-app et vm3-bdd. | [p. 20](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=20) |
| [Figure 28](Figure_28.png) | Services du serveur Wazuh sur VM5 : réception des agents, analyse, API actifs. | [p. 21](../../rapport/Rapport_Final_M352_G1_Isolation_Durcissement_multiVM.pdf#page=21) |


---

| [← Résolution DNS et synchronisation NTP](../05-dns-ntp/) | [Index des preuves](../) | [Conformité CIS initiale →](../07-cis-avant/) |
|:---|:---:|---:|

<div align="center">

[Accueil](../../) · [Architecture](../../architecture/) · [Configurations](../../configs/) · **Preuves** · [Reproduction](../../reproduction/PROCEDURE.md) · [Scripts](../../scripts/) · [Rapport](../../rapport/) · [Soutenance](../../presentation/)

</div>
