# 6. Applications connectées, n8n et messageries

## Le catalogue Apps

Apps rassemble des services que Nod peut consulter ou modifier selon les outils exposés et les droits du compte. La recherche tolère des fautes communes et des abréviations ; des catégories facilitent le parcours. Le propriétaire choisit le service, démarre la connexion et examine les permissions. Le catalogue peut évoluer sans que chaque combinaison de compte, pays et opération soit disponible sur une installation particulière.

Gmail, Google Calendar, Google Drive, Google Sheets, Google Docs, Slack et Outlook sont des exemples explicitement intégrés. Outlook regroupe email et calendrier dans une même connexion, selon les permissions effectivement accordées. L'assistant peut rechercher, lire, résumer, préparer et accomplir les opérations que le service expose. Cette souplesse ne signifie pas que Nod remplace toute l'interface d'administration de chaque application.

Pendant l'installation initiale, connecter Gmail ou Outlook est facultatif. On peut continuer sans email et ajouter des outils plus tard. Une application peut proposer plusieurs comptes, une reconnexion, une nouvelle autorisation ou une déconnexion. Reconnect ne confère pas magiquement une permission absente de la configuration OAuth du service : l'opérateur doit parfois d'abord changer les scopes demandés.

## Deux circuits de connexion à distinguer

Les applications gérées via Composio passent normalement par le service de connexion configuré, puis Composio et l'application de destination. Les demandes et résultats traversent ces intermédiaires. Le propriétaire doit donc connaître le compte concerné, les permissions, les opérateurs et la couverture de rétention réelle. L'auto-hébergement de Nod ne supprime pas automatiquement ce trajet.

Les applications personnalisées livrées, dont Notion, Linear, Qontext et n8n, utilisent leurs propres connexions MCP. Notion peut lire et créer des pages selon les droits accordés ; Linear travaille avec les projets et issues accessibles ; Qontext lit et écrit les fichiers autorisés au membre connecté. Qontext ne permet pas à Nod d'administrer les membres, les clés API ou les sources du service. Le fait de connecter ces apps ne met pas automatiquement en place une surveillance événementielle.

Les écrans de connexion privés empêchent d'avoir à coller un jeton dans le chat. Le modèle reçoit le résultat exploitable de la connexion, pas le secret de saisie. Une erreur conserve la raison utile du fournisseur avec les secrets retirés. Une ancienne fenêtre d'authentification remplacée ne doit plus terminer un flux neuf ; la version 0.10.9 inclut des corrections de comportement des popups OAuth.

## Ajouter un serveur MCP

Connect MCP permet de nommer un serveur, de saisir son URL et de choisir le mode pris en charge : connexion navigateur, jeton ou clé API. Le nom sert ensuite à retrouver cette connexion. Pour un serveur ajouté par ce circuit, Manage accounts permet de le renommer. Le nom s'applique aux comptes de cette carte.

L'adresse est normalement HTTPS. Une adresse privée ou locale peut être utilisée lorsqu'elle est fournie ou confirmée par le propriétaire ; une adresse suggérée par le modèle suit des restrictions plus fortes. La portée de l'origine reste importante : un jeton destiné à un serveur ne doit pas suivre arbitrairement une autre adresse. Sous Docker, localhost désigne le conteneur de Nod ; dans une application de bureau il désigne son ordinateur.

Le client utilise Streamable HTTP et peut essayer un transport HTTP+SSE plus ancien dans certains cas. Un appel de fonction échoué n'est pas répété automatiquement. Un serveur peut proposer beaucoup d'outils ; chacun reste soumis aux contrôles pertinents. Le serveur distant reste responsable du respect complet de son contrat d'entrée, notamment des contraintes que le client ne valide pas intégralement.

## API HTTP et outils CLI

Pour un service absent du catalogue, Nod peut proposer une voie d'accès : serveur MCP, méthode et chemin d'une API HTTP ou commande d'un outil CLI. Le propriétaire termine l'authentification dans une page privée. Le serveur ajoute ensuite les éléments secrets nécessaires à l'appel autorisé.

Une CLI peut provenir d'un paquet npm, d'un paquet PyPI ou d'un programme HTTPS déclaré. Chaque installation est séparée et exécutée comme son propre utilisateur Linux, avec un environnement construit pour cette commande. Les variables acceptées correspondent à des identifiants et réglages d'authentification, et non à des variables arbitraires de chargement de code. Un script écrit par l'agent dans le workspace ne reçoit pas pour autant les mêmes clés.

La durée d'une commande connectée est bornée, avec une limite propre à l'installation manquante. Les fichiers du workspace peuvent être passés comme arguments ; les sorties et erreurs peuvent contenir des informations privées malgré les masques de secrets connus. Une CLI donne accès à ce qu'elle expose et à ce que le compte autorise, pas à une garantie que toute commande concevable est sûre.

## Fichiers joints et saturation des services

Une action Composio peut recevoir un fichier du workspace par un descripteur contrôlé. L'envoi n'a lieu qu'à l'exécution, après une confirmation lorsqu'elle est nécessaire. Le propriétaire approuve des fichiers précis : s'ils changent ou disparaissent entre-temps, la proposition ne peut pas être exécutée telle quelle. Les limites documentées comprennent 15 Mo par fichier dans ce circuit et 90 Mo cumulés dans une action.

Un fichier renvoyé par une application est conservé dans le workspace et reste privé jusqu'à publication. Les téléchargements et le modèle peuvent être soumis à des plafonds distincts. MCP, API et CLI utilisent leurs propres conventions d'envoi : une opération qui fonctionne dans une connexion n'établit pas l'équivalence dans une autre.

Une réponse 429 ou 503 du service de connexion peut provoquer une pause commune aux lectures automatiques des apps qui le partagent. Les délais suivent Retry-After lorsqu'il existe, avec des plafonds et une progression documentés. Une lecture demandée par le propriétaire peut encore être tentée une fois ; une action engageante est refusée pendant la pause plutôt que répétée de façon ambiguë. Le message d'erreur doit nommer la cause et le moment utile pour réessayer.

## Construire et exploiter n8n

L'intégration n8n se connecte au MCP d'instance. Elle demande une instance accessible et son activation dans Settings, Instance-level MCP. La connexion peut employer OAuth ou le jeton MCP prévu ; une clé API n8n ordinaire n'est pas interchangeable avec ce jeton. L'adresse locale peut être préremplie lorsque le serveur détecte l'instance au port attendu, mais la connexion reste une action du propriétaire.

Quand on demande explicitement « un workflow n8n », Nod lit les définitions de nœuds de l'instance, écrit un workflow sous forme de code, le vérifie et le crée dans n8n. Il peut aussi diagnostiquer une exécution échouée, modifier un workflow existant et construire un Agent n8n. Sans indication n8n dans la demande ou son contexte, il utilise plutôt ses tâches et planifications propres.

Les tests emploient des échantillons. Les nœuds qui écriraient ou appelleraient un service extérieur peuvent être remplacés par des données de test ; Nod vérifie alors ce que ces étapes auraient transmis. Ce mode démontre une partie de la logique, mais pas un véritable envoi au destinataire ni les droits de toutes les connexions réelles. Un bon résultat précise les branches testées et les étapes encore nécessaires.

Un workflow reste brouillon jusqu'à demande de publication. Les identifiants de services se configurent dans n8n : Nod ne les crée ni ne les lit comme de simples données. La réponse peut inclure le graphe du workflow, sa vue Code et Open in n8n ; Telegram reçoit plutôt une image. Une exécution réelle non demandée doit passer le circuit d'autorisation.

## Telegram

Channels guide la création d'un bot dans BotFather, la saisie privée de son jeton et le jumelage d'un compte Telegram par Start ou commande de jumelage. Nod accepte ensuite la conversation privée liée. Les groupes et leurs sujets sont ignorés, même si le bot est administrateur. Changer de compte suppose un nouveau jumelage.

Le mode de polling fonctionne sans callback HTTPS public. Un mode webhook existe pour les serveurs correctement configurés. Le propriétaire peut revoir l'identité liée, déconnecter et reconnecter sans perdre arbitrairement le compte choisi. Les erreurs d'enregistrement et de livraison doivent rester distinctes : sauvegarder la configuration ne suffit pas à prouver que les messages arrivent.

Telegram adapte la mise en forme, les listes, tableaux et longs messages. Il peut recevoir des documents, images, vidéos et audio. Sa limite d'entrée hébergée de 20 Mo par fichier est plus petite que celle de Nod ; les sorties partagées peuvent aller jusqu'à 50 Mo selon le circuit. Les commandes de tâches et les réactions donnent accès aux mêmes travaux que dans l'application.

## WhatsApp QR et Cloud API

La connexion QR lie un appareil WhatsApp et peut utiliser Message yourself ou un autre téléphone jumelé. Elle évite un compte développeur Meta et un callback public. Elle repose toutefois sur Baileys, un client non officiel : une évolution WhatsApp peut rompre la connexion et des restrictions de compte restent possibles. Un numéro dédié évite de confondre ce bot avec toutes les conversations personnelles.

Nod ignore les groupes, statuts, autres conversations et l'ancien historique. Les messages à soi-même arrivent silencieusement et WhatsApp n'y montre pas tous les indicateurs de saisie. Les clés d'appareil sont chiffrées dans l'installation. Reconnect réemploie le lien sauvegardé ; une déconnexion de l'appareil nécessite un nouveau QR.

Cloud API est un autre mode : application Meta, numéro professionnel, secrets et callback HTTPS public. Sa fenêtre de réponse est de 24 heures après le dernier message du propriétaire. La documentation limite ce circuit au texte et renvoie vers Nod pour les fichiers et étapes privées. Il ne faut donc pas présenter QR et Cloud API comme deux boutons offrant exactement les mêmes fonctions.

## Continuité et limites des messageries

Les notes vocales, fichiers, stickers, contacts et localisations sont traités selon les capacités de chaque adaptateur. Une localisation partagée est un instantané, pas un suivi permanent. Les cartes de contacts ne donnent pas l'autorisation de contacter quelqu'un. Une pièce jointe vocale ou un fichier ne confirme pas une action ; une réponse textuelle adaptée est requise.

`/tasks`, `/status`, `/stop` et `/clear` commandent les tâches ou le contexte. `/usage` produit un résumé de dépense et un relevé ; `/memory` donne une synthèse et un export. Certains résumés sont écrits par le modèle et comptent dans l'usage, tandis que l'export est tiré des données sauvegardées.

Les identifiants, paiements et reprises de navigateur exigent l'application Nod. Un assistant local répond seulement lorsque son hôte est éveillé, connecté et que Nod tourne. Une reprise réseau peut délivrer des messages en attente ; elle ne garantit pas la récupération de tout historique externe. Un résultat d'envoi incertain n'est pas répété automatiquement pour éviter les doublons.

Sources : [Apps](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/connect/apps.mdx), [MCP, API et CLI](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/connect/mcp-api-cli.md), [n8n](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/n8n.md), [messageries](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/channels.mdx) et [définitions d'apps](https://github.com/n8n-io/nod/tree/nod-v0.10.9/src/apps).
