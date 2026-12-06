# 1. Architecture et circulation d'une demande

## Les composants et leurs responsabilités

L'interface Web est une application React. L'application de bureau l'entoure d'une coque Electron et ajoute des services natifs : ouverture de fichiers, notifications, accès contrôlé aux fichiers locaux et utilisation de fenêtres d'autres applications. Telegram et WhatsApp constituent d'autres portes d'entrée vers le même assistant. L'interface n'est pas le composant qui porte seul la politique de sécurité : les décisions d'exécution appartiennent au serveur.

Un processus Node.js héberge l'API Fastify, les fonctions du serveur, la boucle de l'agent et les travaux planifiés. PostgreSQL conserve les messages, états de tâches, confirmations, usages et files de travaux. `pg-boss` contribue à l'ordonnancement durable. Un redémarrage ne doit donc pas transformer tout travail en simple contenu perdu dans la mémoire vive d'une fenêtre.

Le moteur d'agent utilise Pi. Il ouvre des sessions de travail, reçoit les demandes, choisit ses étapes et appelle des outils. Les implémentations de fournisseurs sont placées derrière des interfaces : modèle, navigateur, intégrations, exécution de commandes et autres capacités. Le fichier `src/server/composition.ts` assemble ces composants. La séparation entre `ports`, `providers`, `runtime`, `server` et `web` vise à éviter qu'un détail de fournisseur ou un accès aux variables d'environnement se disperse dans toute l'application.

L'espace de travail est un environnement Linux distinct, utilisé pour exécuter des commandes et produire des fichiers. Le navigateur de Nod tourne dans un autre conteneur, avec son propre profil. Les clés des fournisseurs de modèles restent côté serveur ; elles ne sont pas simplement placées dans les variables du conteneur où l'agent exécute du code. Un outil CLI connecté suit un circuit particulier pour recevoir uniquement les variables d'authentification nécessaires à cet outil.

Dans l'application de bureau, PostgreSQL fonctionne nativement à côté du serveur. Le navigateur et l'espace de travail utilisent l'ordinateur privé de Nod. Sous Windows, ce dernier repose sur WSL 2. Un serveur auto-hébergé utilise une organisation Docker différente, avec PostgreSQL conteneurisé. Cette distinction explique qu'une conversation puisse s'ouvrir alors que l'espace de travail ou le navigateur local ne sont pas encore prêts.

```mermaid
flowchart TD
  U[Propriétaire : bureau, Web ou messagerie] --> S[Serveur Node et API]
  S <--> DB[(PostgreSQL et travaux durables)]
  S --> A[Agent de travail Pi]
  A --> T[Politique serveur et Trust]
  T --> M[Modèles et services distants]
  T --> I[Applications connectées]
  T --> W[Conteneur espace de travail]
  T --> B[Conteneur navigateur]
```

Ce schéma simplifie les échanges. Il ne représente ni un accès direct de chaque outil à tous les secrets, ni une garantie d'étanchéité absolue. Les routes et implémentations réelles fixent les possibilités de chaque capacité.

## Du message au résultat

Une entrée devient un tour de travail : message du propriétaire, déclenchement d'une planification, événement d'application ou reprise d'une session. Le serveur enregistre ce tour et un travail de vidage de file. Un worker le prend en charge, récupère les informations utiles et ouvre la session d'agent appropriée. Les messages qui arrivent pendant une étape sont conservés et lus à une frontière d'exécution, plutôt que d'être perdus ou de modifier silencieusement les arguments d'une action déjà commencée.

Pour une question courte, l'agent peut répondre directement. Pour une recherche ou une mission conséquente, il crée une tâche enregistrée. Celle-ci garde son objectif, son plan, ses questions et ses résultats. La conversation principale peut traiter d'autres demandes pendant ce temps. Les réponses adressées à la tâche lui sont routées ; une réponse ambiguë peut nécessiter une question de clarification.

Avant une opération concernée par la politique d'action, le serveur construit une proposition précise : service, compte, action et arguments. Une autorisation peut provenir de la demande courante, d'une instruction de planification enregistrée, d'une consigne permanente ou d'une règle applicable. Le contrôleur ne peut pas fabriquer une nouvelle source d'autorité à partir d'une page ou d'un courriel. Une confirmation humaine éventuelle porte sur cette proposition, pas sur un droit permanent et indéfini.

Une fois les contrôles passés, l'exécution garde un lien avec le tour actif. Le serveur utilise un verrou et un jeton de clôture croissant pour refuser une écriture provenant d'un tour devenu périmé. Le résultat et l'usage sont enregistrés, puis l'interface reçoit les changements. L'application Web relit l'état sauvegardé ; une mise à jour supplémentaire peut provoquer une nouvelle lecture, sans annuler indéfiniment celle déjà en cours.

## Ce qui est séparé et ce qui est partagé

Une session de tâche a son propre historique d'agent. Le chat principal, les planifications et certaines activités automatiques ont aussi leurs sessions. Le navigateur attribue un onglet à chaque travail, mais conserve un profil partagé : les connexions et certains états de site, notamment les paniers, peuvent donc être communs. Les dossiers de tâches organisent les fichiers ; ils ne constituent pas une barrière d'accès entre tâches du même propriétaire.

La mémoire durable du propriétaire vit hors du workspace de conversation, dans le stockage privé du serveur. Un effacement du contexte de chat ne supprime pas automatiquement cette mémoire ni les fichiers et planifications. Un export de conversation ou un relevé d'usage ne remplace pas une sauvegarde cohérente de la base, des volumes et de la clé de chiffrement.

Le contrôleur d'action et le modèle chargé de la mémoire sont des appels spécialisés. Leur rôle et leurs entrées diffèrent de ceux de l'agent principal. Ils peuvent cependant passer par la même connexion et le même fournisseur de modèles. Leur contexte réduit une surface d'influence ; il n'implique pas que le fournisseur soit incapable de voir les deux requêtes ni qu'un processus matériel distinct leur soit réservé.

## Conséquences pratiques

Un assistant personnel de bureau dépend de plusieurs disponibilités : modèle, base locale, WSL ou runtime équivalent, réseau et applications connectées. Un indicateur global « connecté » ne démontre pas que toutes les capacités sont opérationnelles. Pour qualifier une installation, vérifier séparément la réponse du modèle, l'ouverture de la base, un fichier réellement manipulé dans le workspace, une page réellement ouverte dans le navigateur et une action de service contrôlée.

Fermer une fenêtre peut laisser Nod actif dans la zone de notification ; arrêter Nod ou éteindre son hôte arrête les réponses locales et les planifications. Un serveur distant reste disponible tant qu'il fonctionne. L'application de bureau peut aussi se connecter à ce serveur : l'endroit où l'on voit l'interface ne correspond alors pas nécessairement à l'endroit où les fichiers sont traités.

Sources : [architecture](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/how-it-works/architecture.mdx), [sessions de tâches](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/how-it-works/task-sessions.md), [composition du serveur](https://github.com/n8n-io/nod/blob/nod-v0.10.9/src/server/composition.ts) et [tours de travail](https://github.com/n8n-io/nod/blob/nod-v0.10.9/src/server/thread.ts).
