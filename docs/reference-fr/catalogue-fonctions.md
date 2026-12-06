# Catalogue des capacités

Référence nod-v0.10.9. Ce catalogue contient 193 entrées ; les conditions et limites détaillées figurent dans les chapitres.

## Conversation

Emplacement : Chat, bureau ou Web. Prérequis : Connexion de modèle pour les réponses générées.

- F001 : Conversation commune.
- F002 : Texte et mise en forme.
- F003 : Pièces jointes et images.
- F004 : Brouillon persistant.
- F005 : Réponse à une sélection.
- F006 : Recherche historique.
- F007 : Messages pendant le travail.
- F008 : Ligne d’activité.
- F009 : Questions à choix.
- F010 : Réactions emoji.
- F011 : Notifications.
- F012 : Commande clear.
- F013 : Arrêt global.
- F014 : Signalement de bug.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/chat.md).

## Voix

Emplacement : Chat et Voice & audio. Prérequis : Micro autorisé, transcription disponible.

- F015 : Enregistrement avant envoi.
- F016 : Choix du microphone.
- F017 : Préécoute.
- F018 : Transcription locale.
- F019 : Transcription cloud.
- F020 : Entrée audio native compatible.
- F021 : Réponses parlées.
- F022 : Voix locales.
- F023 : Choix et échantillons de voix.
- F024 : Lecteur et vitesse audio.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/chat.md).

## Tâches

Emplacement : Chat et Scheduled. Prérequis : Mission et modèle disponibles.

- F025 : Création de tâche persistante.
- F026 : Travaux parallèles.
- F027 : Plan et état de tâche.
- F028 : Attente et reprise.
- F029 : Routage des corrections.
- F030 : Modèle par tâche.
- F031 : Renommage.
- F032 : Arrêt individuel.
- F033 : Refus d’une étape.
- F034 : Activité détaillée.
- F035 : Résultat documenté.
- F036 : Transformation en planification.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/tasks.md).

## Planifications

Emplacement : Scheduled. Prérequis : Hôte actif et fuseau configuré.

- F037 : Rappel unique.
- F038 : Travail récurrent.
- F039 : Pause et reprise.
- F040 : Modification d’instruction.
- F041 : Run now.
- F042 : Historique des exécutions.
- F043 : Modèle par planification.
- F044 : Avis de retard.
- F045 : Idées de planification.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/schedules.md).

## Proactivité

Emplacement : Notifications et Chat. Prérequis : Automatic preparation activée.

- F046 : Lecture de sources.
- F047 : Préparation privée.
- F048 : Nudges contextualisés.
- F049 : Report d’un nudge.
- F050 : Clôture et refus.
- F051 : Retour d’utilité.
- F052 : Budget de préparation.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/nudges.md).

## Workspace

Emplacement : Tâche et panneau de fichiers. Prérequis : Runtime privé opérationnel.

- F053 : Commandes Linux.
- F054 : Exécution Python.
- F055 : Conversion Office.
- F056 : Outils PDF.
- F057 : Téléchargement vidéo.
- F058 : Fichiers partagés entre tâches.
- F059 : Historique de commandes.
- F060 : Import de pièce jointe.
- F061 : Publication de résultat.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/workspace.md).

## Artifacts

Emplacement : Artifacts. Prérequis : Fichier partagé depuis le workspace.

- F062 : Bibliothèque de résultats.
- F063 : Recherche par titre.
- F064 : Tri.
- F065 : Vue liste ou grille.
- F066 : Filtres de type.
- F067 : Versions antérieures.
- F068 : Use in message.
- F069 : Suppression de toutes versions.
- F070 : Export PDF.
- F071 : Export CSV.
- F072 : Export Excel.
- F073 : Pages HTML autonomes.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/workspace.md).

## Navigateur

Emplacement : Navigateur de Nod. Prérequis : Runtime navigateur opérationnel.

- F074 : Navigation et lecture.
- F075 : Clics et formulaires.
- F076 : Captures de page.
- F077 : JavaScript de page.
- F078 : Téléchargements.
- F079 : Téléversements.
- F080 : Onglet par travail.
- F081 : Reprise humaine.
- F082 : Reconnexion de vue.
- F083 : CAPTCHA limité.
- F084 : Validation sur autre appareil.
- F085 : Sessions persistantes.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/browser.mdx).

## Vault

Emplacement : Vault. Prérequis : Clé et stockage privés disponibles.

- F086 : Identifiants enregistrés.
- F087 : Saisie privée de login.
- F088 : Import de logins pris en charge.
- F089 : Authentificateur pris en charge.
- F090 : Métadonnées masquées.
- F091 : Gestion des éléments.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/trust/vault.mdx).

## Paiement

Emplacement : Vault et Approve payment. Prérequis : Carte valide et confirmation dédiée.

- F092 : Ajout de carte.
- F093 : Approbation d’un paiement.
- F094 : CVV non conservé.
- F095 : Liaison au montant.
- F096 : Liaison aux origines de champs.
- F097 : Résultat incertain conservé.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/trust/payments.mdx).

## Connexions

Emplacement : Apps. Prérequis : Compte et droits du fournisseur.

- F098 : Catalogue Composio.
- F099 : Comptes multiples.
- F100 : OAuth privé.
- F101 : Reconnexion.
- F102 : Déconnexion.
- F103 : MCP personnalisé.
- F104 : Renommage MCP.
- F105 : API HTTP.
- F106 : CLI isolée.
- F107 : Origine privée confirmée.
- F108 : Fichiers d’actions.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/connect/mcp-api-cli.md).

## n8n

Emplacement : Apps et Chat. Prérequis : MCP d’instance activé.

- F109 : Connexion à n8n.
- F110 : Construction workflow.
- F111 : Modification workflow.
- F112 : Diagnostic d’exécution.
- F113 : Tests à échantillons.
- F114 : Brouillon par défaut.
- F115 : Publication demandée.
- F116 : Agent n8n.
- F117 : Aperçu du graphe.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/n8n.md).

## Canaux

Emplacement : Channels. Prérequis : Canal lié et hôte disponible.

- F118 : Jumelage Telegram.
- F119 : Polling Telegram.
- F120 : Webhook Telegram.
- F121 : WhatsApp QR.
- F122 : WhatsApp Cloud API.
- F123 : Fichiers et voix adaptés.
- F124 : Commandes de tâches.
- F125 : Commande usage.
- F126 : Commande mémoire.
- F127 : Réactions.
- F128 : Reconnexion conservant le lien.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/channels.mdx).

## Fichiers locaux

Emplacement : Privacy & data. Prérequis : Application desktop et accès activé.

- F129 : Lister.
- F130 : Lire du texte.
- F131 : Importer dans Nod.
- F132 : Créer un dossier.
- F133 : Écrire du texte.
- F134 : Modifier du texte.
- F135 : Exporter depuis Nod.
- F136 : Déplacer ou renommer.
- F137 : Corbeille.
- F138 : Dossiers interdits.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/connect/local-files.md).

## Applications natives

Emplacement : Computer use. Prérequis : Desktop et accessibilité disponible.

- F139 : Lister les apps.
- F140 : Ouvrir une app.
- F141 : Lire une fenêtre.
- F142 : Capturer une fenêtre.
- F143 : Presser ou choisir.
- F144 : Saisir du texte.
- F145 : Raccourci autorisé.
- F146 : Indicateur d’activité.
- F147 : Arrêt immédiat.
- F148 : Apps interdites.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/connect/computer-use.md).

## Mémoire

Emplacement : Settings Memory. Prérequis : Sauvegarde de mémoire activée pour apprendre.

- F149 : Notes durables.
- F150 : Sources de notes.
- F151 : Statuts de confiance.
- F152 : Ajout manuel.
- F153 : Édition.
- F154 : Confirmation.
- F155 : Date de fin.
- F156 : Archivage.
- F157 : Restauration.
- F158 : Oubli.
- F159 : Import.
- F160 : Export.
- F161 : Skills appris.
- F162 : Style email.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/memory.md).

## Modèles

Emplacement : Settings Models. Prérequis : Accès fournisseur ou serveur local compatible.

- F163 : Connexions API.
- F164 : ChatGPT pris en charge.
- F165 : Endpoints compatibles.
- F166 : Modèles locaux.
- F167 : Choix et effort.
- F168 : Capacités image et audio.
- F169 : Rechargement du catalogue.
- F170 : Modèles de secours.
- F171 : Rôles spécialisés.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/connect/models.mdx).

## Usage

Emplacement : Usage. Prérequis : Prix ou usage connus selon fournisseur.

- F172 : Registre de coûts.
- F173 : Limite mensuelle.
- F174 : Budget automatique.
- F175 : Point de dépense de tâche.
- F176 : Détail des actions.
- F177 : Relevé et export.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/spending.md).

## Confiance

Emplacement : Serveur et confirmations. Prérequis : Source d’autorité admissible.

- F178 : Vérification d’intention.
- F179 : Appel de vérificateur séparé.
- F180 : Validation de la source.
- F181 : Contrôle d’instruction.
- F182 : Confirmation liée.
- F183 : Usage unique.
- F184 : Refus après arrêt.
- F185 : Préservation d’incertitude.
- F186 : Données externes non autoritaires.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/trust/approvals.mdx).

## Exploitation

Emplacement : Application ou serveur. Prérequis : Configuration et droits adaptés.

- F187 : Démarrage à la session.
- F188 : Hôte maintenu actif.
- F189 : Mise à jour qualifiée.
- F190 : Sauvegarde complète.
- F191 : Restauration neuve.
- F192 : Rotation de jeton.
- F193 : Suppression des données.

Source : [guide de référence](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/deploy/server-operations.md).
