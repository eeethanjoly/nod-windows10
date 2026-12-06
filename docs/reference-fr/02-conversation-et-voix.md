# 2. Conversation, voix et présentation des réponses

## Une conversation principale commune aux interfaces

Chat reçoit les demandes, les précisions, les décisions et les résultats. Le même propriétaire retrouve sa conversation dans l'application de bureau, dans le navigateur et dans les messageries liées. Une demande commencée dans un canal peut donc faire référence à des informations déjà données ailleurs. Nod répond normalement dans le canal d'origine ; les interventions automatiques peuvent aussi rejoindre le dernier canal de messagerie utilisé.

Il n'existe pas un système de fils indépendants comparable à une collection de discussions que l'on crée librement. Changer de sujet consiste à écrire la nouvelle demande. La commande `/clear`, envoyée seule en texte, remet le contexte principal à neuf et nettoie sa vue, mais conserve les anciens messages recherchables, les tâches indépendantes, les fichiers, la mémoire, les applications et les réglages. Il faut donc distinguer cette remise à zéro du contexte d'une suppression de toutes les données.

Le modèle suit la langue du dernier message clair du propriétaire, sous réserve d'une consigne explicite. Une réponse très courte peut conserver la langue précédente. Le choix de voix, le fuseau horaire et les formats de date restent des paramètres distincts. Demander un document en anglais ne devrait pas transformer toutes les réponses ultérieures en anglais lorsque la conversation reste en français.

## Écriture, brouillons et pièces jointes

Le compositeur permet du texte mis en forme, des liens, du code et des pièces jointes. Entrée envoie sur ordinateur et Maj+Entrée insère une ligne ; les interfaces tactiles adaptent ce comportement. Les messages peuvent atteindre 100 000 caractères, avec un comptage pouvant attribuer deux unités à certains symboles. Au-delà, Nod conserve le brouillon et demande de raccourcir ou de joindre un fichier.

Le collage reprend le texte brut pour préserver les caractères littéraux, l'indentation et les passages qui ressemblent à du Markdown. La barre d'outils peut ensuite appliquer une mise en forme voulue. Ce détail importe lorsqu'on transmet du code, une citation ou une instruction précise : le texte d'une sélection citée reste distinct du message que le propriétaire ajoute lui-même.

Un brouillon non envoyé est conservé sur cet appareil pour ce compte et cette conversation. Ses fichiers téléversés sont vérifiés après rechargement. Une opération de téléversement interrompue peut demander de fournir le fichier d'origine à nouveau. Les fichiers non envoyés deviennent éligibles au nettoyage après une période de grâce documentée de 24 heures ; garder un brouillon ouvert renouvelle ses fichiers. Les pièces jointes envoyées et les fichiers publiés sont conservés.

Chaque fichier joint peut atteindre 90 Mo. Les images prises en charge peuvent être fournies directement au modèle lorsque celui-ci sait les lire ; les limites de vision sont plus petites que la limite générale de pièce jointe. Les autres fichiers passent par le workspace lorsqu'il est disponible. L'ouverture de Chat n'établit donc pas à elle seule qu'une feuille ou un PDF a été copié dans l'environnement de travail.

## Réponses, recherche et navigation

On peut répondre à un message, répondre à un passage sélectionné, copier un bloc de code, copier une table ou copier le Markdown d'une réponse. Les citations sont navigables : on rejoint l'original puis on retrouve sa position précédente. La recherche de chat montre des correspondances avec leur auteur et leur date. Le chargement progressif de l'historique conserve la position de lecture ; un contrôle ramène aux derniers messages.

La ligne d'activité distingue les étapes annoncées, les outils en cours, les sources consultées et l'attente du modèle. Elle peut exposer quatre opérations récentes, sans publier un second message à chaque étape. Un nouveau message envoyé pendant le travail est mis en attente jusqu'à une frontière d'exécution. Il ne faut pas interpréter cet accusé de réception comme une interruption immédiate d'un envoi déjà en cours.

Les questions à choix permettent de sélectionner une ou plusieurs options, d'ajouter une réponse libre, de joindre un fichier ou d'écarter la question. Une ancienne question arrêtée ou remplacée cesse d'être utilisable. Les réactions emoji peuvent être interprétées comme une réponse ; un pouce sur une confirmation peut confirmer l'action exacte montrée. Retirer ensuite la réaction ne défait pas une opération déjà réalisée.

## Enregistrement et transcription de la voix

La fonction vocale usuelle est une note enregistrée, préécoutée puis envoyée. On maintient le microphone ou utilise le raccourci prévu, on termine l'enregistrement, puis on choisit de l'envoyer. Ce parcours se distingue d'un appel permanent où Nod écouterait continuellement : aucun tel mode n'est établi par les contrôles décrits ici.

Le propriétaire choisit le microphone après avoir accordé l'accès demandé par le navigateur. Si le périphérique disparaît, le système peut reprendre le microphone par défaut. Un enregistrement reste dans sa fenêtre jusqu'à envoi et n'est pas restauré après un rechargement. Sa durée maximale documentée est de cinq minutes. Les formats et plafonds dépendent ensuite du circuit audio utilisé.

Nod peut transcrire avec un service compatible connecté ou avec un modèle local préparé sur l'hôte. Le premier usage peut télécharger environ 80 Mo. L'enregistrement et sa préécoute restent possibles pendant cette préparation ; l'envoi attend son terme. Une préparation échouée peut être relancée sans devoir considérer qu'un message a déjà été envoyé au modèle.

Un modèle doté d'une entrée audio peut recevoir le véritable enregistrement ; un modèle textuel travaille sur la transcription. La transcription interne sert également aux contrôles privés et d'autorisation. Un compagnon textuel peut traiter les requêtes sans enregistrement, les résumés ou les décisions de confiance, tout en conservant le modèle audio choisi pour les demandes pertinentes.

## Voix de réponse et lecture audio

Dans Settings, Voice & audio permet de choisir une voix, d'écouter des échantillons et de régler les réponses parlées : Auto, après audio, toujours ou Off. Off empêche la production automatique de réponses parlées mais n'empêche pas de demander explicitement un fichier audio. Une voix particulière conserve son identité ; le choix automatique suit les connexions disponibles et la langue lorsque cela est possible.

Des fournisseurs cloud tels qu'OpenAI, OpenRouter ou ElevenLabs peuvent fournir transcription ou synthèse selon la connexion. Leur accès API et leurs crédits sont distincts d'un abonnement à un produit de chat. Les voix gratuites locales demandent un téléchargement d'environ 180 Mo. Certaines sont liées à une langue ; d'autres voix cloud sont multilingues. La disponibilité exacte du catalogue peut changer chez le fournisseur.

Les réponses audio ne se lancent pas toutes seules. Le lecteur propose lecture, pause, déplacement dans le fichier, forme d'onde lorsque le format le permet et vitesses de 0,75 à 2 fois la vitesse normale. Ouvrir un autre audio arrête le précédent. Un format long ou non décodable peut rester lisible sans forme d'onde.

## Résultats visuels, notifications et erreurs

Nod peut présenter une liste, un programme, une comparaison, un brouillon d'email, un diagramme, des images ou un plan de sièges. Les cartes conservent leurs détails et leurs sources. Une carte à choisir doit être valide avant envoi ; certains autres résultats peuvent retomber sur du texte lorsqu'une correction de structure ne suffit pas. Des contrôles d'agrandissement ouvrent ces éléments dans le panneau de fichiers.

Les notifications sont facultatives. Leur activation ne vaut pas permission permanente du système : une interdiction du navigateur ou de Windows peut empêcher leur livraison. Les horaires silencieux et le son se règlent séparément. La présence d'un message dans Chat constitue une autre information que la confirmation d'une bannière livrée sur chaque appareil.

En cas d'erreur, le produit conserve autant que possible le fournisseur, le statut et la cause utile. Un contexte devenu irrécupérable peut proposer Restart chat sans supprimer les données durables. Le signalement de bug permet de relire le diagnostic et sa capture avant envoi. Les masques de secrets ne doivent pas être considérés comme une preuve qu'un rapport ne contient plus aucune information privée.

Source : [Chat et voix de Nod 0.10.9](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/chat.md). Implémentations utiles : [enregistrement](https://github.com/n8n-io/nod/blob/nod-v0.10.9/src/web/hooks/use-voice-recorder.ts) et [services vocaux](https://github.com/n8n-io/nod/blob/nod-v0.10.9/src/server/speech.ts).
