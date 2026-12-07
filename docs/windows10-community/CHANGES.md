# Changements de Nod Windows 10 Community

L’application conserve la version upstream `0.10.9`. Le suffixe `win10.N` identifie une révision communautaire ; il ne signifie pas une nouvelle version officielle de n8n. Voir la [qualification et ses limites](QUALIFICATION.md).

## 0.10.9-win10.3 — candidat de réparation du démarrage

Le candidat source de la branche `codex/nod-windows10-startup-repair` corrige le nettoyage d’une fenêtre de démarrage déjà détruite. L’accès à `window.webContents` pendant ce nettoyage pouvait lever une exception et empêcher l’ouverture normale, même quand le service local répondait.

Le nettoyage réutilise la référence du contenu capturée avant la destruction et devient idempotent. Le lot ciblé de transitions et de sécurité propriétaire a réussi ses quatorze entrées TAP. Deux cas natifs avec de vraies fenêtres BrowserWindow ont réussi.

Un paquet personnel `win10.3` a ensuite été installé sur un PC Windows 10. Les contrôles ont comparé 18 fichiers installés, le code principal et le runtime. Le chat s’est ouvert avec l’historique préservé. Le runtime local est devenu prêt, avec les conteneurs workspace et navigateur en exécution. L’acceptation manuelle de l’utilisateur reste à obtenir.

La publication prévue porte sur les sources et la documentation. Le paquet personnel configuré pour le lecteur F: reste non publié et ne constitue pas un installateur universel. Les modèles, comptes externes, fonctions audio, coexistence et désinstallation restent non qualifiés. Les sept lots hors ligne et trois contrôles de nettoyage de `win10.2` restent attribués à cette révision.

Une exécution globale de `settings.test.mjs` sous Windows n’a pas été entièrement verte : 365 entrées TAP, dont 305 réussites, 50 échecs, 9 annulations et 1 test ignoré. Un test relisait lui-même l’objet détruit ; sa référence d’événement a été corrigée et le lot ciblé de transitions et de sécurité propriétaire a ensuite réussi. Ce bilan global précède cette correction du test.

Les autres sorties incluent des contraintes de fixtures sous Windows : création de liens symboliques refusée, OpenSSL ou outils POSIX absents, droits `powercfg` et délais de sous-processus. Six scénarios d’updater Darwin échouaient aussi sur la base `893d114` dans cet environnement (sept entrées TAP avec le parent). Ces résultats ne constituent pas une qualification globale sous Windows ni une qualification de macOS.

## 0.10.9-win10.2 — fiabilité des résultats planifiés

Cette révision a été préparée sur la branche `codex/nod-windows10-priority-run-status`, puis installée. Sept lots hors ligne et trois contrôles de nettoyage ont réussi dans un environnement isolé. L’ouverture du profil normal a toutefois révélé l’exception de fenêtre traitée par `win10.3`. Les résultats source ci-dessous ne constituent pas une acceptation utilisateur du profil normal.

### Résultats des lectures planifiées

Une lecture planifiée refusée par le service de connexion ne se termine plus en succès lorsque le modèle décrit seulement ce blocage. La reconnaissance exige un HTTP 429 ou 503 et l’un des codes typés `installation_busy`, `public_budget_exceeded`, `service_unavailable` ou `security_service_unavailable`. Une attente déjà active conserve cette provenance. Un 503 inconnu ou un 502 fournisseur n’établit pas cette cause ; aucun problème Google ou de facturation n’est déduit du seul statut HTTP.

Un résultat de secours doit provenir d’un travail réussi après le dernier refus, puis le modèle doit déclarer le travail terminé. Un accès mémoire, une recherche de schéma, la gestion de tâches, une connexion remplie sans travail, ou un script navigateur vide ne constituent pas cette preuve. Les résultats HTTP, CLI, MCP et de fichiers sont contrôlés selon leurs contrats. Un nouveau refus invalide les preuves précédentes ; une opération concurrente commencée avant ce refus ne peut pas rétablir leur validité.

Le contrôle est structurel. Le modèle apprécie encore si le travail de secours satisfait la demande. Ce changement n’ajoute pas un vérificateur sémantique indépendant universel.

### Échecs, effets extérieurs et baux

Un refus non récupéré produit un état `failed`, un événement `agent_failed` et un seul message d’échec. La mémoire préparée n’est pas validée comme si le run avait réussi. Les coûts de modèle déjà engagés et les effets déjà appliqués restent conservés.

Une écriture dont la réponse est perdue après dispatch ne devient pas « non exécutée ». Si une action extérieure a commencé, le message d’échec avertit de vérifier son résultat avant de recommencer le travail. Ce changement n’ajoute aucune relance automatique.

Le règlement d’un échec vérifie le jeton du bail dans la transaction serveur. Un ancien worker ne peut pas écraser un bail remplacé ou un arrêt, ni ajouter ensuite son message d’échec. La télémétrie distingue arrêt et perte de bail.

### Vérifications du candidat

| Lot                                                            | Résultat                                                   |
| -------------------------------------------------------------- | ---------------------------------------------------------- |
| Gardes runtime                                                 | 14 scénarios réussis ; 15 entrées TAP avec le parent.      |
| Contrats fournisseurs simulés                                  | 6 entrées TAP réussies, dont un groupe parent.             |
| API et modèle simulé                                           | 4 scénarios réussis ; 5 entrées TAP avec le parent.        |
| Attente existante                                              | 1 scénario réussi.                                         |
| Bail remplacé, arrêt, lecture refusée puis écriture incertaine | 3 scénarios réussis ; 5 entrées TAP avec les deux parents. |
| Contrôles source                                               | Typage, lint, frontières d’architecture et format réussis. |
| Documentation                                                  | 86 pages compilées et liens internes vérifiés.             |

Les nombres TAP comprennent leurs groupes et ne forment pas un total de tests indépendants. Le cas mixte emploie le vrai runtime, le serveur, PostgreSQL et la construction du message ; dispatch, erreur 502 et marqueur d’action extérieure sont synthétiques. Le contrat fournisseur est vérifié séparément avec un proxy simulé. Les modèles et comptes réels, la sémantique d’un modèle réel et l’interface installée restent non qualifiés.

Cette correction adapte le travail de [n8n-io/nod#1918](https://github.com/n8n-io/nod/pull/1918), depuis le commit upstream `80744b78c8707fbf981543db8b3045acbb171516`, avec des gardes supplémentaires issus de la revue. La modification de temporisation séparée de la PR #1919 ne fait pas partie de cette révision. Les licences et mentions [Apache-2.0](../../LICENSE) et [NOTICE](../../NOTICE) sont conservées.

## 0.10.9-win10.1 — base de réparation

Cette base adapte l’installation à Windows 10 22H2 x64, sépare l’identité communautaire, préserve les causes de panne WSL et ajoute une récupération de fenêtre. Le paquet a été reconditionné à partir de la distribution upstream et des sources modifiées ; tous les composants natifs n’ont pas été reconstruits indépendamment.

L’installation silencieuse a été vérifiée. Un accueil natif a été chargé et affiché avec un profil synthétique. Sept lots hors ligne ont couvert composants natifs et codemode, PostgreSQL et persistance, WSL et conteneurs, workspace et fichiers Unicode, isolation, rendu Chromium et API locales ; les trois contrôles de nettoyage ont réussi. Ces lots partagent un même environnement.

Ces essais ne prouvent pas le fonctionnement d’un profil existant, d’un modèle ou compte réel, des fonctions audio, de la coexistence ou de la désinstallation. Leur résultat n’est pas transféré automatiquement à l’artefact d’une révision suivante. Le [guide Windows 10](../src/content/docs/windows/windows-10.md) explique la construction et le choix des dossiers.
