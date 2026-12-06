# 11. Confidentialité, données et frontières de sécurité

## Où passent les informations

Nod garde une base, des fichiers, de la mémoire, des sessions et des éléments chiffrés sur l'hôte qui exécute l'assistant. Lorsqu'il utilise un modèle distant, le fournisseur reçoit les informations utiles aux appels : demande, contexte sélectionné, résultats d'outils et éventuellement images. Une page consultée, un moteur de recherche et une application connectée reçoivent aussi les requêtes nécessaires à leur rôle.

L'auto-hébergement permet de choisir l'hôte et de garder les enregistrements locaux sur ce serveur. Il ne rend pas locaux les appels aux services extérieurs. Une région d'API choisie peut fixer un endpoint pour une connexion, sans établir la résidence géographique de tous les fournisseurs utilisés par une tâche. Les conditions du fournisseur restent à examiner pour les données sensibles.

Le workspace ne reçoit pas les clés des modèles ni la session privée du navigateur. Le navigateur bloque les adresses privées selon ses protections réseau. Les connexions MCP privées entrées par le propriétaire suivent un autre circuit, attaché à l'origine autorisée. Ces différences sont nécessaires pour comprendre pourquoi un serveur local peut être joignable comme connexion explicitement configurée alors qu'un navigateur agent ne peut pas librement visiter tout le réseau domestique.

## Mesure d'usage et traces de conversation

Les nouveaux profils partagent par défaut des données d'usage bornées, selon la documentation, tandis que les traces de conversation démarrent désactivées. Les réglages existants sont conservés. Une mesure d'usage décrit principalement écrans, opérations, timings, coûts, erreurs et données techniques permises ; elle ne doit pas être confondue avec une copie intégrale des conversations.

Quand les traces sont activées, les demandes et réponses de modèle, ainsi que les résultats d'applications qu'elles contiennent, peuvent être envoyées au service de traces configuré. Le masquage cherche à retirer secrets et détails personnels reconnus, sans garantie d'anonymisation parfaite. Le service de traces par défaut annonce une conservation de quatorze jours et un non-usage pour entraîner des modèles ; un autre service applique sa propre politique.

Désactiver un partage arrête les nouveaux envois correspondants. Cela ne supprime pas ce qui a déjà été reçu et n'annule pas nécessairement une transmission engagée. Les demandes de suppression doivent viser le bon opérateur. Un rapport de bug a aussi son propre consentement : il peut joindre un diagnostic et une capture examinables, dont le contenu ne se réduit pas aux événements de mesure d'usage.

L'inscription facultative aux nouvelles du produit suit un consentement distinct. La documentation décrit, pour les services par défaut, un lien entre l'adresse consentie et des données d'usage dans PostHog en Europe, ainsi qu'un circuit Customer.io aux États-Unis. Les choix About you sont séparés des messages libres. Ne rien saisir ou laisser le consentement décoché n'est pas équivalent à s'inscrire puis désactiver la mesure d'usage : les données déjà reçues demandent leur propre suppression.

## Composio et les exceptions ZDR

Le service de connexion par défaut de Nod utilise un projet Composio avec Zero Data Retention activé. Pour les appels éligibles couverts, les arguments, résultats et textes d'erreur ne sont pas conservés dans les journaux d'exécution de Composio. Les métadonnées d'appel et les jetons nécessaires à la connexion restent des catégories distinctes.

La portée est déterminante : les applications Composio Managed OAuth demandent une couverture Enterprise pour bénéficier de cette protection. La documentation 0.10.9 indique que les applications du service par défaut utilisent ces applications gérées et ne disposent pas encore de cette couverture ; le contenu de leurs appels peut donc être gardé dans les journaux jusqu'à un an. Dire seulement « ZDR activé » serait trompeur sans cette exception.

Les fichiers téléversés ou téléchargés temporairement ont une règle séparée, avec suppression annoncée des fichiers de staging après 24 heures. Les événements déclencheurs et requêtes de recherche d'outils ont également leurs règles. ZDR ne limite ni les droits OAuth accordés, ni le contenu conservé par l'application de destination, ni les copies de Nod lui-même. Un service de connexion personnalisé doit être évalué selon son projet, son plan et sa configuration.

## Recherche Web et autres tiers

La recherche Web intégrée passe par l'extension du serveur, et non par le workspace ou le circuit Composio des applications gérées. La configuration par défaut utilise Exa ; d'autres configurations peuvent employer une recherche OpenAI ou un autre fournisseur. Sans clé Exa, le service MCP public peut être utilisé. Consulter une page contacte ensuite le site concerné.

La validité du cache local de pages, la conservation de l'historique Nod, une trace de conversation et le contrat du moteur de recherche sont quatre sujets distincts. La documentation ne promet pas que l'usage du MCP public d'Exa bénéficie d'une absence de rétention. Les journaux de session et d'exécution locaux peuvent conserver les recherches sans expiration automatique générale.

## Secrets, sauvegardes et accès à l'assistant

Les secrets enregistrés sont chiffrés selon les mécanismes de Vault, mais le serveur doit pouvoir les utiliser pour les opérations autorisées. Le jeton d'accès à une installation est donc sensible : qui contrôle l'assistant peut atteindre de nombreuses capacités du propriétaire. Ne pas l'insérer dans un document, un lien partagé publiquement ou un journal de support.

Une sauvegarde peut contenir les conversations, sessions navigateur, documents et secrets nécessaires au déchiffrement. Elle doit être stockée avec un accès adapté et une protection indépendante. Un export Markdown de mémoire ou un relevé PDF d'usage n'est pas une sauvegarde de ces éléments. Une restauration doit retrouver la bonne révision de logiciel et ses clés d'origine.

Les fichiers joints, textes de fenêtres et captures ne sont pas rendus inoffensifs par le seul fait qu'ils viennent d'un PC personnel. Le modèle peut les recevoir. Les exclusions basées sur des noms ne détectent pas un secret dans n'importe quel document. Le choix du périmètre des dossiers et des apps est une mesure pratique importante.

## Effacement et limites des garanties

Forget pour une note, Delete pour un artifact, suppression d'un identifiant, déconnexion d'une app et déconnexion d'un site n'ont pas la même portée. Delete retire toutes les versions publiées d'un artifact, mais le fichier du workspace peut rester. Déconnecter une app n'efface pas les copies de ses résultats déjà utilisées dans une conversation.

Remove all data dans une application de bureau locale supprime le profil, son ordinateur privé et les brouillons concernés, puis rouvre l'installation initiale. La désinstallation du programme conserve normalement les données. Un serveur connecté n'est pas effacé par la réinitialisation d'un client. Les fournisseurs extérieurs gardent leur propre responsabilité de conservation et de suppression.

Le contrôle d'intention, les protections de chemins, le masquage de secrets et les frontières réseau réduisent des risques différents. Aucun ne constitue à lui seul une certification, un audit indépendant exhaustif ou une preuve de conformité réglementaire. Les détails et limites documentés doivent accompagner toute évaluation de sécurité sérieuse.

Source principale : [confidentialité 0.10.9](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/trust/privacy.md). Compléments : [modèle de sécurité](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/trust/security-model.md), [guide de revue](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/trust/security-review.mdx) et [Composio ZDR](https://docs.composio.dev/docs/security/zero-data-retention).
