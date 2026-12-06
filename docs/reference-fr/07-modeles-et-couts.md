# 7. Modèles, routage et coûts

## Connexion et choix du modèle

Settings, Models permet de connecter un fournisseur, de choisir un modèle et d'ajuster les réglages qu'il expose. Nod prend en charge plusieurs familles de connexions : clés API, connexion ChatGPT lorsque le plan et le service le permettent, passerelles, fournisseurs nommés, endpoints compatibles OpenAI et serveurs locaux. Le catalogue est lié à une connexion : deux comptes chez un même fournisseur peuvent avoir des droits et quotas différents.

La liste des modèles peut venir du compte ou d'un catalogue livré avec Nod. Elle ne constitue pas une preuve de crédit disponible ni d'accès à chaque modèle. Reload models rafraîchit les capacités et paramètres lorsque le fournisseur le permet. La documentation 0.10.9 énumère notamment OpenAI, Anthropic, Google, OpenRouter, Bedrock, Azure et plusieurs routeurs ; elle ne permet pas de déduire qu'un abonnement grand public quelconque suffit à leur API.

Le choix d'un modèle peut inclure son effort de raisonnement, ses capacités d'image ou d'audio et ses contraintes de contexte. Les paramètres proposés doivent venir des capacités connues du modèle. Un réglage enregistré devenu indisponible peut être remplacé par un effort supporté sans changer silencieusement le modèle lui-même. Une interface d'icônes facilite la distinction, mais la qualité réelle doit être évaluée sur les usages prévus.

## Un modèle pour plusieurs rôles possibles

Le modèle de conversation n'est pas nécessairement celui de toutes les opérations. Nod permet des sélections pour les tâches, les planifications et le travail autonome. Des appels spécialisés servent à la mémoire, à la rédaction d'un court statut, aux confirmations ou au contrôle d'intention. Un même fournisseur peut ainsi recevoir plusieurs requêtes distinctes pour une seule mission.

Le contrôle d'action utilise par défaut le modèle sélectionné, avec son réglage de raisonnement le plus bas selon la documentation. Un opérateur peut modifier ce choix ou préférer des modèles de décision. Le chapitre 10 explique pourquoi il faut distinguer rôle séparé, contexte séparé et véritable isolement de processus. Choisir un modèle principal local ne démontre pas à lui seul que chaque autre service configuré reste local.

Un modèle audio peut avoir un compagnon textuel pour les requêtes sans enregistrement. Un modèle à contexte plus petit peut recevoir une sélection réduite de faits et demander des lectures complémentaires. Des images ou fichiers acceptés par l'interface ne garantissent pas qu'ils sont entièrement envoyés sous une modalité compatible avec tous les modèles.

## Sauvegardes de modèles et reprise après erreur

On peut choisir des modèles de secours. Une reprise automatique n'est admissible que dans les conditions prévues, notamment avant une étape ayant déjà produit un effet, une approbation ou une réponse. Une bascule de modèle ne doit pas servir à rejouer aveuglément une action dont le résultat est inconnu.

Une erreur conserve le fournisseur, le modèle, le statut et les détails utiles après masquage des secrets. Certains refus de clé ou de connexion demandent une reconnexion ; un quota, un réseau interrompu ou un modèle absent nécessitent un traitement différent. Les demandes automatiques peuvent être mises en pause après des échecs répétés, avec progression du délai ; les comptes et modèles indépendants restent disponibles.

Nod vérifie un modèle choisi avec une petite requête dans certaines situations. C'est utile pour découvrir une connexion rejetée, mais cette vérification n'établit pas toutes les capacités d'un modèle ni la solidité de son raisonnement. Pour un endpoint local, il faut vérifier le routage, les outils, le format attendu et les temps de réponse, pas seulement la présence du serveur.

## Comprendre Usage

Usage réunit les dépenses enregistrées et les actions. `model_usage` est le registre de référence du code. Les requêtes principales, les appels spécialisés et certaines opérations vocales apparaissent selon les informations de prix connues. Lorsque le fournisseur renvoie un prix effectif pris en charge, Nod peut l'utiliser ; ailleurs il calcule une estimation à partir d'un tarif ou indique l'absence de prix.

Une estimation dans Nod n'est pas une facture. Elle peut ignorer certaines remises, modalités d'abonnement, frais de passerelle, variations ou opérations externes. Le coût affiché doit être rapproché de la facturation du fournisseur pour une décision financière. Un fournisseur sans prix connu ne transforme pas le calcul en coût nul.

La limite mensuelle, le budget de préparation automatique et le seuil de point de contrôle d'une tâche sont des mécanismes distincts. Une tâche peut demander de continuer avant d'avoir atteint la limite mensuelle. Relever un seuil ne remplace pas l'autorisation d'une action particulière. Les relevés et exports facilitent l'analyse par demande, modèle, outil et période selon les données disponibles.

## Choisir une configuration

Pour une première qualification, choisir une connexion réellement disponible, un modèle compatible avec les outils utilisés et un plafond de dépense adapté. Tester d'abord une demande textuelle, puis une lecture, un fichier et un petit travail à plusieurs étapes. Ajouter la voix ou les tâches autonomes après avoir compris leurs flux et leur coût.

Un modèle local évite d'envoyer ses requêtes au fournisseur d'un modèle cloud, mais réclame des ressources et une capacité d'outils suffisantes. Des modèles plus petits peuvent se tromper davantage, y compris dans le rôle de contrôleur. Une passerelle apporte de la souplesse, mais devient un intermédiaire supplémentaire à examiner. La qualité et la confidentialité doivent être évaluées pour chaque rôle, et pas seulement sur le nom du modèle principal.

Sources : [modèles](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/connect/models.mdx), [modèles locaux](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/connect/local-models.mdx), [dépenses et limites](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/spending.md) et [registre de coûts](https://github.com/n8n-io/nod/blob/nod-v0.10.9/src/server/ledger.ts).
