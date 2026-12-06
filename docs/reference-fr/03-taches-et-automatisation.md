# 3. Tâches, planifications et préparation automatique

## Quand Nod crée une tâche

Une question rapide peut être résolue dans Chat. Une comparaison documentée, une recherche sur plusieurs sources, la préparation d'un rapport ou une attente de réponse extérieure justifient une tâche persistante. Le propriétaire n'a pas à sélectionner manuellement un mode technique. Nod conserve alors un objectif et une session de travail propres, avec des messages rattachés à la demande qui les a motivés.

Deux demandes indépendantes peuvent lancer deux tâches. Une correction comme « pour les hôtels, seulement près du métro » doit être rattachée à la recherche existante. Répondre directement à son message aide le routage. Si l'intention ne permet pas de choisir une cible, Nod demande laquelle modifier. Une question d'état peut être traitée dans Chat sans changer le but de la tâche.

Chaque tâche partage le workspace et la mémoire du propriétaire. Un dossier de tâche permet de retrouver brouillons et résultats, mais ne rend pas les fichiers invisibles aux autres tâches. Les informations partagées ne sont pas automatiquement insérées en entier dans tous les contextes d'agent : l'historique individuel et les lectures utiles restent nécessaires.

## Lire et commander une tâche

Une carte montre un titre, un état, l'étape courante, le résultat attendu, les attentes extérieures, la prochaine vérification et le modèle affecté. Le plan peut être présenté comme une liste d'étapes. La page Scheduled rassemble tâches et planifications ; les détails donnent accès à l'activité et aux commandes. Une tâche terminée renvoie vers sa réponse finale lorsqu'elle existe.

Les états permettent de distinguer travail, attente et fin : Queued, Working, Needs you, Waiting, Checking back, Done, Failed et Stopped. Une tâche bloquée sur une question reste en attente jusqu'à une réponse pertinente. Un message sans rapport dans la conversation ne doit pas compter comme sa réponse. Après un échec, répondre au message permet de continuer dans la session enregistrée.

Stop sur une tâche arrête cette tâche et ses assistants. Skip this step refuse une proposition particulière tout en laissant les autres étapes se poursuivre. Le Stop principal a une portée plus large et ferme les tâches ouvertes. Aucun de ces contrôles ne peut rappeler un email déjà accepté par son fournisseur.

Le propriétaire peut renommer l'affichage d'une tâche sans réécrire son objectif initial, lui affecter un modèle spécifique, demander un état et transformer un travail achevé en planification. Une modification reçue pendant une étape peut être marquée comme mise en attente ; une opération extérieure déjà engagée peut encore finir. Ce comportement appelle une distinction visible entre « modification reçue » et « modification appliquée ».

## Résultats, activité et point de dépense

Une tâche livre le résultat à l'endroit demandé. Si le résultat est un document ou une feuille détenue par une application connectée, Nod peut le créer dans cette application. Une recherche longue devient fréquemment un document Markdown accompagné d'un message court. Demander explicitement une réponse complète dans le chat modifie ce choix de présentation.

Show activity affiche les étapes, messages et appels d'outils enregistrés, sans prétendre révéler le raisonnement privé complet du modèle. Show commands ouvre les commandes et sorties conservées. Les journaux sont des éléments de traçabilité, avec leurs limites de longueur ; un code de sortie zéro ne démontre pas à lui seul que le document produit répond bien à la demande.

Une tâche peut demander s'il faut continuer lorsque sa dépense depuis le dernier message adressé à cette tâche dépasse un seuil, 5 dollars par défaut. Ce point de contrôle s'ajoute à la limite mensuelle et aux autres catégories d'usage. Un modèle moins coûteux peut être affecté à la tâche, mais le contrôle d'autorisation peut emprunter une autre sélection définie côté serveur.

## Créer et gérer une planification

Le propriétaire demande dans Chat un rappel unique ou une opération récurrente : « demain à 15 heures » ou « chaque jour ouvré à 8 heures ». Nod sauvegarde l'instruction, les corrections utiles et la temporalité. Une planification équivalente déjà active est réutilisée plutôt que dupliquée. Le fuseau horaire vient du profil et peut être modifié dans General.

Scheduled permet de consulter les instructions, la prochaine exécution, les exécutions récentes, le modèle et les coûts attendus lorsqu'ils sont connus. On peut suspendre, reprendre, renommer, modifier, supprimer ou déclencher Run now. Des idées de planification peuvent être proposées depuis les usages et les applications connectées ; une suggestion ne constitue pas à elle seule une planification approuvée.

Le déclenchement ne supprime pas le contrôle des actions. Une instruction « préparer un résumé » n'autorise pas soudain un envoi à un tiers. Une consigne récurrente explicitement approuvée peut couvrir le travail défini, tandis que les règles actuelles du propriétaire et les corrections restent pertinentes. Une approbation qui change seulement l'heure ne vaut pas approbation d'un nouveau destinataire.

## Livraison, retards et hôte arrêté

Un résumé ou rappel demandé doit être livré à chaque exécution ; une surveillance peut rester silencieuse en l'absence de changement utile. Un échec ou une limite de dépense fait l'objet d'un avis. Les résultats restent visibles dans Nod et peuvent rejoindre Telegram ou WhatsApp, selon le canal lié utilisé récemment.

Une installation locale dépend d'un ordinateur éveillé, connecté et de Nod actif. Après un arrêt, une planification due peut rattraper une exécution, sans reproduire automatiquement toutes les occurrences manquées. Les retards et les occurrences sautées sont signalés. Après une sortie de veille, une période de stabilité évite de lancer immédiatement un travail lors d'un réveil très bref.

Le démarrage à l'ouverture de session n'est pas un démarrage autonome avant toute connexion utilisateur. Après une panne de courant, l'hôte peut donc attendre une connexion. Pour des opérations qui doivent rester disponibles lorsque le PC dort, l'auto-hébergement sur un serveur répond à un besoin différent du simple maintien d'une fenêtre ouverte.

## Préparation automatique et nudges

Automatic preparation est une option, désactivée sur les nouveaux profils. Nod lit les sources prises en charge, recherche un besoin concret et prépare du travail privé avant d'interrompre le propriétaire. Une idée générale ou une amélioration possible ne suffit pas, selon la politique documentée, à devenir un engagement ou une urgence.

Un nudge explique ce qui a changé, ce qui a été préparé et la prochaine étape proposée. Le propriétaire peut demander à voir le brouillon, l'envoyer, le reporter, indiquer qu'il s'en est occupé, le refuser ou donner un retour sur son utilité. Le silence ne vaut ni acceptation ni autorisation de relance insistante. Une évolution réellement nouvelle peut justifier une nouvelle intervention.

La documentation décrit une vérification des nouveaux mails Gmail toutes les quinze minutes et du calendrier Google principal toutes les trente minutes, sans requête de modèle pour le seul test de changement. D'autres connexions n'ont pas automatiquement une surveillance périodique. Une connexion MCP qui permet une lecture à la demande ne prouve donc pas qu'un événement la réveillera en arrière-plan.

Le worker de préparation ne peut pas envoyer, réserver, acheter, supprimer ni rédiger dans les applications connectées. Il lit, prépare et conserve du travail privé. Pour agir à l'extérieur, il ouvre un circuit normal de tâche avec les contrôles habituels. Son budget mensuel par défaut est de 5 dollars. Les horaires silencieux retiennent généralement ses interventions, avec des conditions particulières pour les sujets à fort impact et échéance proche.

Sources : [tâches](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/tasks.md), [planifications](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/schedules.md), [nudges](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/nudges.md) et [moteur proactif](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/how-it-works/proactivity.md).
