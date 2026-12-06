# Nod 0.10.9 — Dossier fonctionnel, technique et sécurité

Édition française du 6 décembre 2026. Référence officielle : tag `nod-v0.10.9`, commit `3f8fcd767b60b8e60f6247f053eb1b2dbf6b85fd`.

## Lire ce dossier

Nod est un assistant personnel capable de converser, de conserver du contexte, de produire des fichiers et d'agir dans des applications ou sur des sites. Une partie de ses opérations se déroule sur l'ordinateur qui héberge l'assistant ; les modèles et les applications connectées peuvent rester des services distants. Le mot « local » ne signifie donc pas que tous les traitements sont hors ligne.

Ce dossier explique ce que le produit permet, comment l'utiliser, les composants qui le réalisent et les contrôles qui entourent une action. Il permet aussi de distinguer une fonction annoncée, son implémentation dans la version étudiée et sa qualification sur une installation particulière. Lire du code et des tests établit l'existence de mécanismes ; cela ne prouve pas qu'un compte fournisseur, un site ou un ordinateur donné fonctionnera sans incident.

La référence produit est la version publique 0.10.9, et non la branche de développement mouvante. Les fichiers de code cités correspondent à ce tag. Les adaptations Windows 10 sont présentées comme des modifications locales distinctes : le support officiel Windows annoncé par le projet reste Windows 11 x64. Aucune affirmation de fonctionnement universel sous Windows 10 n'est déduite d'un déblocage de l'installateur.

Les explications sur les mécanismes internes sont une lecture technique des sources. Les appréciations et propositions d'amélioration sont identifiées comme telles. Les exemples utilisent des personnes, entreprises, fichiers et montants fictifs. Ce dossier ne contient ni clé, ni historique personnel, ni rapport de diagnostic d'une installation réelle.

## Les éléments à retenir avant de commencer

Nod garde une conversation principale, commune à ses interfaces. Pour un travail conséquent, il crée une tâche persistante avec son propre historique et renvoie ses messages dans la conversation. Des tâches différentes peuvent avancer en parallèle. Elles partagent toutefois la mémoire du propriétaire et un espace de fichiers : « tâche séparée » ne veut pas dire « données totalement isolées ».

L'agent de travail propose des appels d'outils. Le serveur applique ensuite des règles de portée et d'autorisation. Pour de nombreuses opérations, il sollicite un contrôleur IA séparément, avec des instructions et des éléments de contexte sélectionnés. Ce contrôleur vérifie si l'action correspond à la demande du propriétaire. Cette séparation de contexte ne constitue pas un isolement matériel du contrôleur : les frontières de conteneurs concernent surtout l'espace de travail et le navigateur.

L'autorisation et la justesse sont deux questions différentes. Une action peut être autorisée tout en contenant une erreur factuelle, un mauvais calcul ou une mauvaise interprétation. Nod prévoit des vérifications, mais un contrôle de permission ne démontre ni l'exactitude du résultat, ni la fiabilité du service extérieur.

Un résultat incertain doit rester incertain. Si un envoi est interrompu, l'absence de réponse du service ne permet pas de conclure qu'il n'a rien reçu. C'est pour cette raison que Nod limite les répétitions automatiques et lie les confirmations à une action précise.

## Parcours de lecture

Pour utiliser Nod, commencer par les chapitres sur la conversation, les tâches, les fichiers et les connexions. Pour comprendre ce qui peut quitter l'ordinateur, lire les chapitres sur les modèles, la confidentialité et les sauvegardes. Pour examiner la vérification d'intention, lire l'architecture puis le chapitre consacré à Trust, aux confirmations et à l'exécution. Le catalogue des fonctions et l'index des sources servent de référence rapide.

Les noms visibles dans l'application sont conservés lorsqu'ils aident à retrouver un contrôle : Chat, Scheduled, Artifacts, Apps, Channels, Usage, Vault et Settings. Le terme « propriétaire » désigne la personne dont les demandes portent autorité dans l'installation considérée. Un mail reçu ou le texte d'une page ne devient jamais une demande du propriétaire simplement parce que l'agent le lit.

Source de version : [release Nod 0.10.9](https://github.com/n8n-io/nod/releases/tag/nod-v0.10.9). Sources du périmètre : [README](https://github.com/n8n-io/nod/blob/nod-v0.10.9/README.md) et [architecture](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/how-it-works/architecture.mdx).
