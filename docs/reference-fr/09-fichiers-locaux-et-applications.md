# 9. Fichiers locaux et utilisation des applications du PC

## Deux capacités desktop distinctes

L'accès aux fichiers locaux et l'utilisation des applications natives sont deux fonctions différentes. La première manipule directement des fichiers dans des emplacements autorisés ; la seconde agit sur les contrôles accessibles d'une application. Elles sont proposées par l'application desktop, avec des restrictions et une activation explicite. Un serveur auquel on se connecte depuis un navigateur n'obtient pas automatiquement le droit de piloter le PC qui affiche cette page.

Ces fonctions visent les travaux commencés par le propriétaire : message, tâche dérivée ou planification qu'il a créée. Une activité lancée par un nouvel email d'une autre personne n'est pas censée pouvoir s'en servir pour lire un dossier local ou prendre le contrôle d'une application. Les helpers d'une tâche ne disposent pas de toutes les mêmes capacités natives que leur parent.

## Activer et limiter les fichiers locaux

Local file access peut être activé dans Privacy & data ou à la suite d'une demande explicite dans Chat. Si l'accès est fermé, Nod demande de l'activer avant d'ouvrir les fichiers. Le réglage couvre les emplacements permis du dossier personnel et des lecteurs externes ; ce n'est pas une autorisation technique initiale limitée à un seul dossier.

Le propriétaire peut maintenir Nod hors d'un dossier par une demande telle que « ne touche jamais au dossier Taxes ». La liste peut contenir jusqu'à 100 dossiers. Nod ne peut pas retirer de lui-même cette interdiction : seul le propriétaire le fait dans Settings. Un déplacement du dossier parent ne doit pas servir à contourner la protection d'un sous-dossier interdit.

Les chemins sont résolus après les liens. Le résultat doit rester dans un emplacement permis. Les dossiers cachés courants, AppData sous Windows, certains répertoires système et les propres données de Nod sont refusés. Les secrets connus par leurs noms ou extensions, comme des clés privées, exports de mots de passe et fichiers de credentials, font l'objet d'exclusions.

## Opérations et plafonds

| Action        | Utilisation                                         | Limite documentée                          |
| ------------- | --------------------------------------------------- | ------------------------------------------ |
| List          | Inventorier un dossier                              | Jusqu'à 500 entrées, plus récentes d'abord |
| Read          | Lire un texte                                       | Jusqu'à 256 Ko                             |
| Copy to Nod   | Importer un document ou une image dans le workspace | Jusqu'à 90 Mo                              |
| Create folder | Créer un dossier                                    | Une création par opération                 |
| Write et Edit | Créer, remplacer ou modifier du texte exact         | Jusqu'à 1 Mo                               |
| Copy from Nod | Enregistrer un résultat du workspace sur le PC      | Circuit contrôlé de copie                  |
| Move          | Déplacer ou renommer                                | Jusqu'à 200 éléments, sans écrasement      |
| Trash         | Envoyer à la Corbeille                              | Jusqu'à 200 éléments                       |

Chaque action passe les contrôles de chemin et le contrôle de confiance applicable. Avant une lecture ou une copie approuvée, Nod vérifie l'identité, la taille et les dates de modification disponibles. Une différence peut arrêter l'action. Cette vérification dépend des informations du système de fichiers : une modification extérieure gardant la même taille et les mêmes dates peut lui échapper.

Les programmes, scripts et raccourcis ne sont pas traités comme de simples documents à réécrire. Windows refuse notamment la création ou modification de types exécutables concernés et l'emploi de noms courts pour modifier des éléments. Les fichiers déjà exécutables sur certains systèmes FAT ou exFAT peuvent rester lisibles et déplaçables tout en étant non éditables.

Les exclusions de secrets ne reconnaissent pas tous les secrets possibles. Un mot de passe placé dans un fichier de notes ordinaire peut être lu. Sous Windows, la documentation signale aussi que le contrôle ne consulte pas l'attribut caché natif de tous les éléments. Une liste d'exclusion personnelle reste donc utile, sans constituer un substitut à des droits d'accès du système.

## Utiliser une application native

Computer use permet de lister les applications en cours, ouvrir une application nommée, lire une fenêtre, observer ses contrôles, choisir une option, presser un bouton, saisir du texte et envoyer certains raccourcis. Les captures portent sur une fenêtre, pas sur l'écran entier. Leur usage dépend des permissions de la plateforme et de l'état de la fenêtre.

L'activation se fait dans Settings, Computer use. Sur macOS, les permissions d'accessibilité et éventuellement d'enregistrement d'écran sont demandées. Sous Windows, l'accès utilise les capacités de la session ; une application administrateur est consultable mais pas pilotable. Sous Linux, les services d'accessibilité et le type de session imposent des limites, et le mode Flatpak documenté ne sait pas encore piloter les autres applications.

Nod ouvre une application lorsque la demande la nomme ou requiert son usage. Une règle durable peut autoriser certains usages futurs, mais une ouverture actuelle ne donne pas un accès illimité pour toutes les demandes suivantes. Le propriétaire peut exclure jusqu'à 100 applications ; Nod ne retire pas ces exclusions lui-même.

## Contrôles avant l'entrée et prise de premier plan

Une opération qui peut changer du contenu passe le contrôle de confiance avec l'application, la fenêtre, le contrôle, la saisie proposée et une vue du contenu accessible. Remplacer un champ n'est pas équivalent à ajouter du texte au curseur. Le serveur lit à nouveau la fenêtre et refuse si le contrôle ou le contenu pertinent a changé après la vérification.

Pour de grandes listes, la vérification peut utiliser les éléments ciblés, sélectionnés et focalisés plutôt que tout le contenu dynamique. Pour une grande fenêtre, le contexte autour du contrôle est borné. Cela évite qu'un nouveau message sans rapport bloque toute action, mais ne prouve pas que le service d'accessibilité expose chaque information importante.

Sous Windows, taper demande le premier plan. Nod attend une période d'inactivité, affiche une indication visuelle et rend ensuite le focus lorsque c'est pertinent. Une saisie peut utiliser le presse-papiers puis en restaurer le contenu ; un gestionnaire d'historique du presse-papiers peut malgré tout en garder une copie. Le raccourci d'arrêt global Windows documenté est Ctrl+Alt+Maj+Échap.

## Ce qui reste refusé ou en lecture seule

Les terminaux, outils de script, réglages système, outils de sécurité, gestionnaires de fichiers, gestionnaires de mots de passe, portefeuilles et Nod lui-même sont refusés selon les listes reconnues. Les navigateurs personnels et éditeurs de code sont en lecture seule : pour agir sur un site, Nod utilise son propre navigateur. Les raccourcis système concernés sont bloqués.

Une application non reconnue qui sait exécuter des commandes peut ne pas être automatiquement identifiée comme dangereuse. Les applications qui dessinent leurs propres contrôles, dont certains jeux, exposent peu à l'accessibilité. Une fenêtre peut changer entre le dernier contrôle et la réception de l'entrée par Windows. Les captures et textes lus peuvent aussi atteindre le fournisseur de modèle : l'accès natif n'est pas synonyme de traitement privé hors ligne.

Sources : [fichiers locaux](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/connect/local-files.md), [computer use](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/connect/computer-use.md), [contrôleur desktop](https://github.com/n8n-io/nod/blob/nod-v0.10.9/desktop/main/computer-helper.mjs).
