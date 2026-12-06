# 4. Espace de travail, fichiers et bibliothèque Artifacts

## L'ordinateur de travail de Nod

Le workspace est un environnement Linux où Nod peut exécuter des commandes, écrire du code, convertir des fichiers et conserver les résultats d'une conversation. Il est séparé du dossier personnel du propriétaire. Un fichier local n'y apparaît pas automatiquement : il doit avoir été joint, téléchargé depuis une source ou importé par le circuit d'accès aux fichiers locaux.

LibreOffice sert à convertir, rendre ou recalculer les documents et feuilles. Des outils comme qpdf, Ghostscript et pypdf couvrent certaines opérations PDF. Les polices Noto facilitent la restitution d'écritures différentes et des emoji. Python peut recevoir des bibliothèques supplémentaires. Cela ouvre un champ très large de transformations, mais ne constitue pas un catalogue garanti de toutes les opérations de chaque application bureautique.

Un outil de sauvegarde vidéo peut produire un MP4 partageable de 50 Mo au maximum ou conserver une vidéo complète dans le workspace. Les directs et les vidéos qui ne peuvent pas être réduites à une qualité jugée utilisable peuvent être refusés. Les conditions d'accès du site, le format et la taille restent des contraintes externes.

Les commandes n'utilisent pas le même contrôle d'autorisation que les opérations connectées : l'environnement est conçu pour ne pas contenir les clés des fournisseurs ou les sessions du navigateur. Il dispose néanmoins d'Internet. Un script peut transmettre des fichiers présents dans cet environnement. L'isolement protège donc notamment les fichiers hôtes non importés et les clés absentes ; il n'annule pas les risques des documents que l'on décide d'y déposer.

## Observer les commandes et comprendre leurs preuves

Show commands sur une tâche montre chaque commande, son état et sa sortie enregistrée. Exit 0 signifie que le processus s'est terminé sans code d'erreur ; un autre code indique une erreur d'exécution. Finished indique une fin sans code enregistré ; Running, Failed et Interrupted distinguent les états connus. Les commandes de helpers sont identifiées.

L'affichage conserve les 200 dernières commandes de la vue et jusqu'aux 16 000 derniers caractères de la sortie expurgée de chaque commande. La sortie est enregistrée en fin ou en erreur, sans diffusion continue pendant le processus. Les limites d'affichage ne signifient pas que les anciens enregistrements ont été supprimés de la base. Usage peut afficher les mêmes détails et les exporter.

Une commande réussie ne valide pas toute la chaîne de qualité. Par exemple, la conversion d'un DOCX en PDF peut terminer correctement alors qu'un tableau est coupé ou qu'une police a changé. Un contrôle utile vérifie ensuite le contenu et le rendu. De même, un script de calcul doit confronter ses données, unités, hypothèses et totaux à la demande.

## Ouvrir et récupérer les résultats

Les fichiers partagés apparaissent dans le chat et dans un panneau de consultation. Le panneau peut être redimensionné, fermé avec Échap et utilisé pour passer d'un résultat à l'autre. Use in message ajoute un fichier au brouillon ; Download récupère l'original ou une conversion proposée. Sur bureau, les cartes peuvent être glissées vers un dossier et Save to Downloads fournit ensuite Open ou Show in folder.

| Famille                | Consultation proposée                   | Limite importante                                             |
| ---------------------- | --------------------------------------- | ------------------------------------------------------------- |
| Images, audio et vidéo | Agrandissement, zoom ou lecteur intégré | Lecture dépendante du format et du navigateur                 |
| PDF                    | Toutes les pages, avec zoom             | Le document peut rester trop lourd pour un appareil faible    |
| DOCX et PPTX           | Pages ou diapositives                   | Apparence proche de celle d'Office, sans équivalence parfaite |
| Excel, CSV et TSV      | Table et feuilles                       | Les 200 premières lignes de l'aperçu                          |
| Markdown, HTML et SVG  | Rendu et vue Code                       | Aperçu limité en taille                                       |
| Workflows n8n          | Graphe de nœuds et connexions           | Les credentials et l'exécution restent dans n8n               |
| Texte, code et JSON    | Texte avec coloration                   | Plafond de consultation du texte                              |
| ZIP                    | Liste des fichiers                      | Voir la liste n'exécute pas son contenu                       |

La limite générale de partage dans Nod est de 90 Mo par fichier. Les aperçus ont des limites plus petites : 4 Mo pour texte, Markdown, HTML et feuilles ; 25 Mo pour Word ; 60 Mo pour les présentations. Un fichier plus grand peut rester téléchargeable dans son format d'origine.

Les aperçus HTML sont placés dans un cadre isolé. Leurs scripts peuvent fonctionner, mais n'ont pas accès aux comptes de Nod, au réseau, à l'envoi de formulaires ou à de nouvelles fenêtres. Le code de la page n'est pas injecté comme interface native de l'application. Cette restriction explique qu'un prototype HTML dépendant d'un CDN extérieur ne se comporte pas comme une page autonome correctement préparée.

## Artifacts, nouveauté de la version 0.10.9

Artifacts rassemble les fichiers que Nod partage depuis son workspace, au-delà de leur conversation d'origine. Une carte indique un aperçu, un titre, un type, une version et la date de dernière sauvegarde. Search filtre les titres ; les filtres par famille et les contrôles de tri permettent de retrouver les résultats. Le panneau reste l'endroit où lire et réutiliser un élément.

Lorsqu'on demande de modifier un fichier déjà produit, Nod peut enregistrer une nouvelle version de la même entrée. L'identité repose sur son emplacement dans le workspace, c'est-à-dire dossier et nom de fichier. Deux résultats indépendants doivent donc utiliser des noms différents. Un contenu identique enregistré une nouvelle fois n'incrémente pas nécessairement la version. Le sélecteur du panneau permet d'ouvrir une version antérieure.

Les fichiers produits hors du workspace, notamment certaines captures et réponses vocales, ne rejoignent pas automatiquement Artifacts. Les contacts et positions envoyés à une messagerie ne sont pas non plus des entrées de cette bibliothèque.

La bibliothèque est privée au propriétaire. Elle ne fournit pas un lien public que l'on transmettrait à un tiers. Pour partager un résultat, on le télécharge puis on envoie le fichier par un moyen choisi. Une page HTML autonome contient ce qu'il lui faut pour s'ouvrir sans Internet, sous réserve de la manière dont elle a été conçue.

Supprimer un artifact retire toutes ses versions et le fichier publié du chat ; cette suppression n'est pas annulable. Le fichier de travail qui existe encore dans le workspace peut rester présent et être partagé de nouveau à la demande. Il faut donc distinguer suppression de la bibliothèque, suppression du fichier de travail et suppression complète des données de l'assistant.

## Pages conçues pour l'écran et exports

Pour une spécification, un guide, un compte rendu ou une page de référence destinée à la lecture, Nod peut produire un fichier HTML suivant le thème clair ou sombre et prévu pour l'impression. Les formats Word, PowerPoint ou PDF restent pertinents lorsqu'on veut modifier dans un logiciel donné ou transmettre un fichier conventionnel. Les diapositives sont proposées en PowerPoint.

Les téléchargements alternatifs dépendent du format : HTML et Markdown vers PDF, CSV ou TSV vers Excel, Excel vers CSV, OpenDocument de feuille vers CSV. Les autres fichiers restent dans leur format. Au-delà de 4 Mo, les conversions proposées sont limitées, avec une exception documentée pour l'impression PDF des pages HTML.

PDF ouvre la fenêtre d'impression du système, où le propriétaire choisit Save as PDF. L'impression d'une page utilise un cadre séparé sans exécuter ses scripts : le résultat correspond à son état initial, avant les transformations éventuelles de JavaScript. Le Markdown imprimé n'inclut pas ses images. Le CSV exporté d'une feuille ne contient que la première feuille. Lors d'une conversion en Excel, les nombres simples deviennent des nombres, tandis que dates, pourcentages et codes à zéros initiaux restent du texte.

## Organisation et conservation

Le chat principal et les tâches partagent un workspace de conversation. Chaque tâche dispose de sous-dossiers de brouillons et de résultats, et un dossier commun rassemble les fichiers transverses. Une tâche peut lire les résultats d'une autre ; cette organisation favorise la réutilisation, sans constituer une cloison de confidentialité entre projets.

Les fichiers de travail restent disponibles pendant la conversation. Des copies temporaires utilisées par les actions desktop sont nettoyées selon le cache et à la fermeture normale ; un arrêt forcé peut en laisser. La bibliothèque et les exports facilitent la récupération, mais ne remplacent pas une sauvegarde indépendante.

Sources : [Workspace et Artifacts](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/workspace.md), [service des fichiers publiés](https://github.com/n8n-io/nod/blob/nod-v0.10.9/src/server/artifacts.ts) et [frontières du sandbox](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/how-it-works/sandbox-and-browser.md).
