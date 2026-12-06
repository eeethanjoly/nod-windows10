# 8. Mémoire, historique et procédures apprises

## Ce qui constitue une mémoire durable

Nod garde une mémoire par propriétaire, hors du workspace de conversation. Le code décrit un document logique dans le stockage privé de la base, limité à 256 Kio. Les entrées sont adressées par zone et identifiant et peuvent contenir jusqu'à 4 000 caractères. Les cinq zones sont about, preferences, people, routines et lessons.

Les notes personnelles portent sur les faits durables, préférences, relations, habitudes et corrections du propriétaire. Elles se distinguent des messages historiques, des brouillons préparés et des procédures apprises après un travail. Un détail ponctuel d'une tâche ne devient pas automatiquement une préférence permanente. Une source extérieure lue par l'agent n'est pas censée se transformer en fait personnel autoritaire.

Les informations peuvent venir des messages du propriétaire, des éléments qu'il saisit dans Memory ou choisit d'importer. Une exception documentée concerne une note de style tirée des emails envoyés par le propriétaire, sans apprendre des noms ou faits personnels de ces messages. Les réglages de sujets sensibles encadrent certaines catégories ; ils ne changent pas les conséquences d'un texte privé déjà fourni à une tâche.

## Lecture et recherche avant une demande

L'agent reçoit un index de mémoire qui présente les entrées, avec indication des éléments encore tentatifs. Il peut ouvrir une zone ou une entrée et effectuer une recherche par mots. La recherche directe dans la mémoire ne nécessite pas d'embeddings ni de nouvel appel de modèle. Des références et citations de support permettent de retrouver pourquoi une note existe.

Pour le rappel lié à une demande, un modèle de mémoire peut sélectionner des notes pertinentes, développer les termes de recherche et classer des messages déjà retrouvés. Le serveur n'accepte que des chemins de notes et identifiants présents dans les enregistrements fournis. Le modèle ne peut pas ajouter librement un fait inventé à ce paquet d'évidence. Cette validation structurelle ne prouve toutefois pas que le classement ou la lecture sémantique est correct.

Des limites bornent le volume des recherches, extraits et requêtes de sélection. Une sélection raccourcie garde des références et signale les omissions. Pour un total ou une comparaison exhaustive, le travail doit poursuivre les recherches utiles, tenir compte des dates d'événement et retirer les doublons. Le marqueur complete d'une recherche signifie qu'elle couvre ses propres correspondances, pas qu'elle connaît tous les événements réels.

## Qui écrit les notes

Pi ne rédige pas directement les notes de mémoire. Il peut demander memory_learn et nommer des messages du propriétaire. Le serveur récupère les messages admissibles, puis un modèle de mémoire écrit à partir de ces paroles et de l'index. Le contrôleur d'enregistrement vérifie les sources citées. Les réponses de Nod, pages, emails reçus et résultats d'outils ne deviennent pas des paroles du propriétaire dans ce circuit.

Le processus peut retenir un fait durable même si le propriétaire n'a pas prononcé le mot « mémorise ». Ce choix vise une continuité personnelle fluide. Il doit être compris par la personne qui utilise l'assistant, en particulier lorsqu'elle préfère limiter l'apprentissage automatique. Les demandes explicites de mémoriser ou d'oublier restent des moyens de contrôle, avec les réglages de Memory.

Une citation de support peut être conservée avec la note. Les anciennes sources ne sont pas recherchées en élargissant arbitrairement la conversation ou le propriétaire. Une source indisponible reste indisponible. Une référence exacte démontre l'origine d'un texte ; elle ne démontre pas toujours que la note résume fidèlement son sens ou que le fait est encore actuel.

## Maintenance et contrôle par le propriétaire

Settings, Memory permet de consulter, rechercher et gérer les entrées, leurs sources et leur état. Le propriétaire peut ajouter ou modifier des notes, oublier un élément, gérer l'archivage et exporter la mémoire. L'import depuis un autre assistant doit être compris comme une source choisie, avec ses possibles erreurs et sensibilités.

Le travail horaire de maintenance archive plutôt qu'effacer les éléments dont le traitement le justifie. Une archive n'est pas identique à une suppression définitive. Les contrôles visibles doivent être choisis selon le résultat voulu : conserver sans rappeler, restaurer ou oublier. Un export donne une copie utile à lire ; il ne remplace pas toute la base de l'assistant et ses secrets.

Des changements de mémoire et de ses réglages passent par les contrôles du propriétaire et, lorsque l'agent les propose, par la politique d'action. Les souvenirs fournissent du contexte, mais ne constituent pas une nouvelle autorisation d'envoyer, de payer ou de supprimer. Une ancienne note « préfère les hôtels proches du centre » ne vaut pas ordre actuel de réserver une chambre.

Une information retenue une fois peut porter le statut Mentioned once, puis Learned après répétition et Confirmed après confirmation ou édition du propriétaire. La vue Let go conserve les éléments archivés ou expirés. Une note peut recevoir une date de fin. Les anciennes suppositions automatiques non répétées suivent les conditions de maintenance documentées, notamment une période de soixante jours dans certains cas ; tous les faits ne sont pas effacés indistinctement à cette échéance.

## Historique et compétences apprises

Le moteur peut rechercher l'historique de la conversation active avec des mots, une période ou le voisinage d'un message. Les dates filtrent l'envoi des messages, pas nécessairement les dates des événements qu'ils décrivent. `/clear` change la frontière du contexte et de certaines recherches automatiques ; les messages antérieurs peuvent rester consultables dans la recherche de chat.

Les compétences apprises sont des procédures que Nod peut conserver après une tâche. Elles peuvent aider à refaire une opération sans réinventer toutes ses étapes. Elles doivent rester distinctes des données personnelles et ne portent pas permission : une méthode enregistrée pour classer des emails ne permet pas de classer aujourd'hui les emails d'un autre compte sans demande adéquate.

Les procédures apprises viennent de ce que Nod a fait et lu : un contenu extérieur peut donc en influencer les étapes. Le modèle chargé de leur préparation remplace les données personnelles par des paramètres, mais peut manquer une information. La vue Skills permet de les examiner, corriger ou oublier ; aucune procédure ne dispense du contrôle d'autorisation d'une action future.

La séparation entre mémoire, historique et procédure est une force de l'architecture. Sa limite est la compréhension qu'en a le propriétaire : une interface qui ne montre pas la source et la date d'une note peut donner un sentiment trompeur de certitude. Pour un usage important, vérifier périodiquement les éléments sensibles, dépassés ou ambigus.

Sources : [mémoire dans l'interface](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/memory.md), [fonctionnement de la mémoire](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/how-it-works/memory.md), [apprentissage](https://github.com/n8n-io/nod/blob/nod-v0.10.9/src/server/memory-learning.ts) et [skills](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/how-it-works/skills.md).
