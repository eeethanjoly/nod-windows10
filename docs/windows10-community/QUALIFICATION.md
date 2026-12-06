# Qualification : Nod Windows 10 Community

**Le candidat `0.10.9-win10.1` n’est pas encore qualifié pour une utilisation complète sous Windows 10.** Les contrôles source, les fixtures, l’installation silencieuse et des essais natifs isolés ont réussi. Une fenêtre d’accueil a été affichée et le runtime hors ligne a été testé sous Windows 10. Les modèles, comptes externes, fonctions audio et parcours avec un profil existant restent à valider.

État documentaire au **6 décembre 2026**. Base upstream : [Nod `nod-v0.10.9`](https://github.com/n8n-io/nod/tree/nod-v0.10.9), commit `3f8fcd767b60b8e60f6247f053eb1b2dbf6b85fd`. La cible est Windows 10 22H2 x64, build 19045 ou plus récent. Une cible déclarée n’est pas une compatibilité démontrée.

Cette édition communautaire est indépendante et n’est ni approuvée ni prise en charge par n8n. Le code upstream est sous [Apache-2.0](../../LICENSE), avec ses [mentions](../../NOTICE). Les composants embarqués et services tiers gardent leurs licences et conditions. La licence du code ne rend pas gratuits les modèles, services de connexion ou autres prestations.

## Comprendre les niveaux de preuve

| Statut                  | Ce que cela établit                                                                          | Limite                                                                                       |
| ----------------------- | -------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| **Source validée**      | Le contrôle indiqué compile ou vérifie le code du candidat.                                  | Ne démontre pas son exécution sur un PC installé.                                            |
| **Fixture validée**     | Un scénario ciblé réussit avec données fictives, environnement isolé ou doubles de services. | Ne démontre pas une intégration réelle ni tous les cas de panne.                             |
| **Essai natif isolé**   | Un composant livré fonctionne sur Windows 10 avec un profil jetable et des données fictives. | Ne démontre pas son fonctionnement avec un profil existant, un modèle ou un service externe. |
| **Composants comparés** | Des versions, dépendances et fichiers précis correspondent au payload upstream.              | Ne constitue pas un audit complet ni une reconstruction indépendante.                        |
| **Non qualifié**        | Aucune preuve suffisante n’a été obtenue pour cette version et ce scénario réel.             | Ne signifie ni réussite ni suppression de la fonction upstream.                              |

La présence d’une fonction dans le code ou la documentation upstream ne signifie pas qu’elle a été testée dans cette adaptation. Un test d’une version antérieure n’est pas reporté comme réussite de `0.10.9-win10.1`.

## Contrôles effectués

- **Compilation source serveur et interface : réussie.** `pnpm run build` a terminé le contrôle de types, la construction Vite et celle de l’interface desktop.
- **Disponibilité des fenêtres : fixtures réussies.** Le lot ciblé compte 13 scénarios. Il vérifie l’attente du renderer possédé avant remplacement de la fenêtre de démarrage.
- **Causes de panne et récupération : cinq scénarios réussis.** Délai dépassé, échec de chargement, preload, arrêt du renderer et navigation conservent une cause exploitable et proposent une récupération explicite.
- **Identité communautaire : cinq scénarios réussis.** Profil, fichiers temporaires, session, politique de mise à jour et gestion des jetons de traces sont couverts par des fixtures ciblées.
- **Génération du paquet : six scénarios isolés réussis.** Ils couvrent l’identité, les défauts publics sans chemin personnel ni métadonnées vendeur, les options locales et le rejet d’options invalides.
- **NSIS : deux compilations de payloads factices réussies.** Elles couvrent les défauts publics et les options locales. Aucun de ces installateurs n’a été exécuté.
- **Classification des erreurs WSL : fixture réussie.** Un délai dépassé ou `ERROR_TIMEOUT` conserve sa cause ; il n’est pas transformé en preuve que WSL manque.
- **Documentation du site : construction et liens internes validés.** Ces contrôles ne valident pas l’exécution de l’application.
- **Fenêtre native Windows 10 : essai isolé réussi.** Le code principal installé, avec un profil synthétique et un environnement Windows réel, a chargé et affiché l’accueil en 1200 × 860 pixels. Aucun profil normal ni modèle réel n’a été utilisé.
- **Runtime hors ligne : sept lots sur sept réussis.** Le harnais a vérifié les composants natifs, PostgreSQL, WSL, les conteneurs, le workspace, le rendu Chromium et les API locales. Les trois contrôles de nettoyage ont réussi. Ces lots partagent un même environnement et ne représentent pas sept validations indépendantes de toutes les fonctions.
- **Persistance et fichiers : essais isolés réussis.** PostgreSQL a conservé ses données fictives après relance. Le workspace a exécuté du shell et manipulé des fichiers Unicode et des artefacts synthétiques, avec contrôles d’isolation.
- **API locale : accès contrôlé vérifié.** La requête de configuration sans clé a reçu HTTP 401 ; les requêtes authentifiées de configuration, mémoire, tâches, horaires, usage, travail, statut desktop et onboarding ont reçu HTTP 200. Le modèle est resté non configuré.

Les lots de fixtures peuvent se recouper. Leurs nombres ne doivent pas être additionnés comme un total de tests indépendants. Les premiers tests de fenêtre emploient des fixtures. Un essai natif séparé a ensuite affiché la fenêtre d’accueil avec un profil synthétique ; il ne valide pas l’ouverture d’un profil existant.

Sources des contrôles : [fixtures desktop](../../desktop/test/settings.test.mjs), [fixtures runtime](../../desktop/test/runtime-assets.test.mjs) et [génération Windows](../../desktop/scripts/build-windows.mjs).

## Ce paquet est reconditionné, pas entièrement reconstruit

Le code serveur et les interfaces du candidat ont été construits depuis les sources. Le paquet Windows communautaire a été généré à partir de la distribution officielle `0.10.9` et des changements communautaires. L’installeur réel a été compilé, puis exécuté silencieusement avec un code de sortie nul. Les métadonnées, les fichiers de démarrage et d’interface, la déclaration de désinstallation et l’empreinte du runtime installé ont été vérifiés. La copie de fichiers ne prouve pas le fonctionnement du produit ; les essais natifs isolés sont décrits séparément ci-dessous.

La comparaison a confirmé la version upstream, le runtime associé et les versions déclarées des dépendances de production. Douze fichiers backend sélectionnés, dont composition, confiance, coûts et mémoire, sont identiques au payload officiel. Cette sélection ne couvre pas chaque fichier ou composant.

Le lancement Electron, les binaires natifs et les composants Linux du runtime ne sont pas tous reconstruits indépendamment dans ce lot. Des composants upstream peuvent conserver leurs propriétés ou signatures d’origine. Cela n’authentifie pas l’assemblage communautaire final. Aucune signature de production de cet assemblage n’est attestée ici.

Une construction intégrale reproductible devra reconstruire les composants requis, conserver les versions exactes, vérifier leurs licences et comparer les sorties. Voir le [guide Windows 10](../src/content/docs/windows/windows-10.md) et les [exigences desktop](../src/content/docs/deploy/desktop-app.mdx).

## Installation, fenêtre et runtime : essais isolés réussis

L’installation silencieuse et ses fichiers ont été vérifiés. Après redémarrage de Windows, la distribution WSL de Nod et celle de qualification ont exécuté une commande de santé. L’empreinte de référence enregistrée pour le guest normal correspond au runtime 0.10.9 attendu. Cela n’établit pas à lui seul que chaque fichier ou service du profil existant fonctionne.

Avec un profil synthétique, la fenêtre d’accueil native a été chargée et affichée. Un harnais distinct a validé le runtime livré hors ligne : composants natifs et codemode, PostgreSQL avec lecture, écriture et persistance après relance, WSL et conteneurs, shell, fichiers Unicode, artefacts, isolation, rendu Chromium et API locales. Son nettoyage a réussi. Le navigateur a utilisé une page de test hors ligne ; ni la navigation Internet, ni le contrat complet des outils navigateur ne sont démontrés par cette capture.

Aucun modèle n’était configuré pendant ces essais. Les réponses HTTP de mémoire, tâches ou planifications démontrent l’accès à ces routes, pas l’apprentissage, l’exécution d’une tâche ou le déclenchement d’un horaire. La désinstallation, la coexistence et les parcours avec un profil existant restent non qualifiés.

Le profil communautaire est séparé par défaut. Les deux éditions partagent le protocole `nod://`, dont Windows ne conserve qu’un gestionnaire actif. Les options de réutilisation d’un profil exigent une sauvegarde et l’arrêt de l’autre édition. Ces garanties restent à éprouver par des essais de coexistence et de restauration.

## Matrice des familles de fonctions

Les statuts concernent uniquement les preuves obtenues pour ce candidat. **Aucun modèle réel, compte OAuth, canal personnel, paiement ou destinataire réel n’a été utilisé dans cette qualification.**

| Famille                                                | Preuve obtenue                                                                                           | Qualification réelle restante                                                                                                  |
| ------------------------------------------------------ | -------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------ |
| Installation, démarrage, récupération                  | Fixtures, installation silencieuse et accueil natif chargé et affiché avec un profil synthétique.        | Profil existant, parcours complet, reprises et désinstallation.                                                                |
| Identité, profil, temporaires et mises à jour          | Fixtures de séparation et politique communautaire validées.                                              | Menu Démarrer, droits, coexistence, espace disque, protocole `nod://` et conservation réelle des données.                      |
| Runtime WSL, PostgreSQL et composants natifs           | WSL, conteneurs, composants natifs et codemode testés ; base jetable relancée avec données persistantes. | Reproductibilité sur d’autres PC, profils existants, migration et exploitation prolongée.                                      |
| Chat, interruptions et tâches longues                  | Code serveur et UI construits.                                                                           | Réponse d’un modèle, Stop, reprise, files de tâches, assistants auxiliaires et résistance aux coupures.                        |
| Workspace, code, fichiers et artefacts                 | Shell, fichiers Unicode, artefacts synthétiques et contrôles d’isolation réussis dans le runtime livré.  | Exports riches, aperçus, tous formats et limites ; parcours réels avec un modèle.                                              |
| Navigateur isolé, navigation et téléchargements        | Chromium et driver livrés démarrés ; rendu et capture d’une page de test hors ligne réussis.             | Navigation Internet, téléchargements, sessions, connexions et contrat complet des outils navigateur.                           |
| Modèles cloud et passerelles                           | Sources et déclarations de dépendances vérifiées.                                                        | Connexion, routage, outils, quotas, erreurs et réponses réelles de chaque fournisseur.                                         |
| Modèles locaux                                         | Fonction présente dans les sources upstream.                                                             | Serveur local compatible, performances, format des outils et qualité de décision sur le matériel cible.                        |
| Coûts, budgets et modèles de secours                   | Registre de coûts échantillonné dans la comparaison de composants.                                       | Tarifs effectifs, limites de dépense, changement de modèle et reprise sans rejouer un effet extérieur.                         |
| Mémoire, historique et compétences apprises            | Sources comparées ; route mémoire authentifiée accessible dans un profil synthétique.                    | Apprentissage réel, recherche, dédoublonnage, correction, oubli, archivage et import/export.                                   |
| Planifications, proactivité et notifications           | Sources comparées ; routes de tâches et planifications accessibles dans un profil synthétique.           | Déclenchement réel, fuseaux horaires, veille, reprise, préparation automatique et notifications.                               |
| Applications connectées et OAuth                       | Fonction présente dans les sources upstream.                                                             | Autorisation, reconnexion, lecture et action sur un compte d’essai propriétaire ; réception des callbacks.                     |
| MCP, API, CLI et n8n                                   | Fonction présente dans les sources et la documentation upstream.                                         | Découverte, authentification, contrat d’outil et exécution sur un service d’essai explicitement autorisé.                      |
| Telegram                                               | Aucune connexion réelle testée.                                                                          | Association, restrictions du propriétaire, messages, pièces jointes, reconnexion et livraison de résultat.                     |
| WhatsApp                                               | Aucune connexion réelle testée.                                                                          | QR ou API, règles du canal, pièces jointes et reconnexion. La connexion QR utilise un client non officiel.                     |
| Voix et audio                                          | Sources construites ; aucune session audio réelle.                                                       | Microphone, transcription, synthèse vocale, conversation vocale, codecs, latence et coûts.                                     |
| Vault, connexions privées et paiements                 | Fonction présente dans les sources upstream.                                                             | Chiffrement réel, conservation de clé, restauration, remplissage privé et autorisation. Aucun paiement effectué.               |
| Fichiers locaux Windows                                | Fonction présente dans les sources upstream.                                                             | Permissions, exclusions, liens, volumes, Corbeille, copies et modifications dans des dossiers fictifs autorisés.               |
| Pilotage d’applications natives                        | Code UI construit ; les fixtures de fenêtres ne testent pas ce pilotage.                                 | Accessibilité Windows, focus, saisie, presse-papiers, exclusions et restrictions des applications.                             |
| Contrôles de confiance et sécurité                     | Sources comparées, fixtures ciblées et requête de configuration sans clé refusée avec HTTP 401.          | Décisions de confiance avec un modèle, confirmations, contenus hostiles et contrats externes. Aucun audit de sécurité complet. |
| Confidentialité, télémétrie et traces                  | Fixtures de non-reprise du jeton vendeur et de jeton explicitement fourni validées.                      | Vérification réseau réelle, préférences, masquage et absence de fuite. La confidentialité dépend aussi des services choisis.   |
| Hébergement serveur, plusieurs appareils et assistants | Fonction documentée upstream.                                                                            | Déploiement distinct, accès distant, isolation des propriétaires, reconnexion et limites d’exploitation.                       |
| Sauvegarde, restauration, migration et suppression     | Aucune restauration réelle de ce candidat.                                                               | Sauvegarde complète avec secrets nécessaires, restauration jetable, compatibilité de schéma et suppression contrôlée.          |
| Interface, langues et accessibilité                    | UI construite ; fixtures de disponibilité et accueil natif synthétique affiché en 1200 × 860.            | Profil existant, parcours complets, français, clavier, lecteur d’écran, zoom, contraste et autres résolutions.                 |

Les refus de sécurité et confirmations ne garantissent pas la justesse de chaque décision du modèle. Un modèle local ne rend pas automatiquement hors ligne les applications connectées, les canaux et les autres services. Voir la [confidentialité](../src/content/docs/trust/privacy.md) et le [modèle de sécurité](../src/content/docs/trust/security-model.md).

## Conditions avant de parler de version qualifiée

1. Vérifier les fichiers finaux, leurs empreintes, leurs versions et l’absence de secrets ou chemins privés dans les métadonnées publiques.
2. Réaliser installation, ouverture, désinstallation et coexistence sur un environnement Windows 10 adapté, avec un profil jetable.
3. Reproduire les essais WSL, base, workspace et navigateur après arrêt complet, puis vérifier les profils migrés et les limites encore ouvertes.
4. Exécuter les tests réels autorisés pour chaque modèle ou service annoncé. Laisser explicitement non testées les autres lignes de la matrice.
5. Vérifier sauvegarde/restauration et rapports expurgés. Activer une route privée de signalement avant une bêta externe.
6. Mettre à jour cette page avec version, contexte reproductible et preuves. Annoncer précisément les scénarios réussis, sans promettre « toutes les fonctionnalités testées ».

## Références

- [Kit de communication et questions bêta](COMMUNICATION.md)
- [Guide communautaire Windows 10](../src/content/docs/windows/windows-10.md)
- [Architecture upstream](../src/content/docs/how-it-works/architecture.mdx)
- [Modèles et connexions](../src/content/docs/connect/models.mdx)
- [Telegram et WhatsApp](../src/content/docs/use/channels.mdx)
- [Exploitation et sauvegardes](../src/content/docs/deploy/server-operations.md)
- [Politique de sécurité upstream](../../SECURITY.md)
