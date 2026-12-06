# 5. Navigateur, identifiants et paiements

## Un navigateur distinct du navigateur personnel

Nod possède son propre navigateur. Il peut ouvrir des pages, lire leur contenu, observer des captures, cliquer, saisir du texte, remplir des formulaires, choisir des options, exécuter du JavaScript, télécharger des fichiers et téléverser ceux de son workspace. Ce navigateur ne récupère pas les onglets, cookies ou mots de passe déjà présents dans Chrome, Edge ou un autre navigateur personnel.

Un travail ouvre son onglet lorsqu'il en a besoin. Le chat, chaque tâche, les exécutions planifiées et les sous-agents peuvent avoir leurs onglets. Les fenêtres ou popups créées par un site restent rattachées au travail qui les a ouvertes. Les onglets se ferment à la fin de leur travail, mais le profil peut conserver les connexions et certains états du site.

Cette persistance évite de se reconnecter à chaque fois. Elle implique aussi un état partagé : deux tâches sur un même marchand peuvent agir sur un même panier. Un onglet distinct ne suffit donc pas à garantir l'indépendance transactionnelle. Pour des opérations simultanées sensibles sur le même compte, il faut vérifier le résultat de chaque étape et éviter de supposer que le panier est réservé à une seule tâche.

## Préparation et engagement

Chercher, parcourir des menus, choisir une date ou préparer un formulaire est différent d'envoyer, commander ou modifier des données. Le contrôleur vérifie les étapes engageantes selon les demandes du propriétaire. Une demande de recherche de vols couvre les recherches et choix nécessaires ; elle ne vaut pas réservation ni création d'un profil voyageur. Une demande d'achat déterminée peut couvrir le panier et la commande correspondants, tout en laissant le paiement par carte soumis à son circuit propre.

Les champs d'un site et leur intention réelle peuvent rester difficiles à interpréter. Un bouton au libellé ambigu ou une commande par coordonnées doit être replacé dans le contexte disponible. Le contrôle n'est pas une garantie qu'aucun site ne trompera le modèle. Les données d'une page restent des données externes, même lorsqu'elles sont incluses dans le corps d'une action proposée.

## Reprendre la main

Quand Nod a besoin d'une connexion, d'une vérification humaine ou d'une décision sur une page, il interrompt le travail concerné et affiche la vue en direct dans Nod. Le panneau indique l'adresse et le contrôle humain. Le propriétaire peut cliquer, saisir, défiler, revenir, recharger et agrandir la vue, puis sélectionner Return to Nod.

Pendant cette reprise, Nod n'observe ni n'agit à la place du propriétaire. Le retour attend la livraison des entrées en cours. Si une entrée échoue, elle n'est pas répétée automatiquement ; il faut examiner la page pour déterminer son état. Une reconnexion de la vue ne rejoue pas le dernier clic. Répondre par message à la tâche constitue un autre chemin de reprise, distinct du contrôle de la page.

Telegram et WhatsApp ne peuvent pas afficher ce navigateur interactif. Une tâche commencée dans une messagerie renvoie donc vers l'application ou le Web pour cette étape, puis reprend dans son canal d'origine. Ce détour protège les écrans privés mais doit être anticipé lorsqu'on veut piloter l'assistant uniquement depuis un téléphone.

## CAPTCHA, validation mobile et passkeys

La politique documentée autorise jusqu'à trois tentatives informées sur certains défis, avec arrêt en cas de blocage, de limitation ou de verrouillage. Le résultat dépend du modèle et du site. Après les tentatives permises, Nod transmet la main et explique ce qu'il a essayé. Cette capacité n'implique pas que tous les CAPTCHA soient résolubles.

Lorsqu'un site demande une approbation sur un autre appareil, Nod peut contrôler la page à intervalles limités, jusqu'à huit vérifications espacées de quinze secondes. Un refus, une expiration ou un résultat toujours ambigu conduit à s'arrêter ou demander de l'aide. Les passkeys du propriétaire ne sont pas disponibles dans le navigateur distant de Nod ; il faut un autre mode pris en charge par le site.

## Ce que contient Vault

Vault conserve les éléments privés utilisés dans les circuits prévus : identifiants de sites, éléments de carte et autres informations sensibles prises en charge. Le principe central est que l'agent de travail ne reçoit pas les mots de passe ou numéros de carte simplement comme un résultat d'outil. Les outils de connexion et de paiement remplissent les champs nécessaires au bon endroit, sans convertir ces valeurs en texte de conversation.

Un identifiant peut être ajouté explicitement ou proposé à l'enregistrement après une connexion manuelle sur un site HTTPS. Save login to Vault reste une action volontaire : saisir un mot de passe pendant une reprise de contrôle ne doit pas automatiquement l'enregistrer comme secret durable. Les sessions du navigateur peuvent toutefois rester connectées après cette visite, indépendamment de la présence d'un mot de passe enregistré.

La protection au repos utilise une clé de Vault conservée selon le mode d'installation. Sur une installation source ou un serveur, perdre la clé tout en conservant les données chiffrées peut rendre ces données illisibles. Copier seulement la base sans la clé ne constitue donc pas une sauvegarde fonctionnelle des connexions.

## Le paiement est un circuit particulier

Un paiement avec une carte enregistrée requiert une approbation dédiée. La demande du propriétaire de commander un produit n'ouvre pas une autorisation générale pour tout montant, marchand ou abonnement. Le récapitulatif doit permettre de comparer les éléments engageants avec la demande et les limites explicitement fixées.

Le code de sécurité de carte n'est pas conservé dans Vault : il est fourni pour chaque paiement. Le modèle reçoit seulement les métadonnées nécessaires, par exemple marque et quatre derniers chiffres pour une carte, nom du login et début du nom d'utilisateur pour un identifiant. Le code de sécurité de carte est traité comme une valeur privée de l'étape prévue. Nod ne demande pas le numéro complet ou le mot de passe dans le chat ordinaire. Les confirmations sensibles se terminent dans Nod, pas dans Telegram ou WhatsApp. Après une réponse incertaine d'un prestataire, la première question est de savoir si le paiement a eu lieu ; répéter l'appel peut créer un doublon.

Le contrôle d'intention vérifie l'autorisation, pas la fiabilité commerciale du marchand ni l'exactitude de toutes ses conditions. Le propriétaire doit pouvoir examiner le récapitulatif et les obligations avant de payer. Un changement de prix, de devise ou de condition ne doit pas être caché derrière une ancienne approbation.

## Vérifier une session et supprimer un accès

Déconnecter une application dans Apps, supprimer un identifiant dans Vault et se déconnecter d'un site dans le navigateur sont trois opérations distinctes. Retirer un mot de passe enregistré ne supprime pas nécessairement un cookie de session déjà accepté par le site. Pour retirer l'accès de manière complète, examiner les sessions actives et les autorisations du fournisseur.

Remove all data dans une application de bureau locale supprime le profil et l'ordinateur privé selon son circuit. Désinstaller seulement l'application conserve normalement les données. Un service extérieur peut garder sa propre trace de connexion jusqu'à révocation de ce côté. Ces différents lieux de conservation justifient un inventaire de comptes et de sessions lors d'un abandon définitif de l'assistant.

Sources : [navigateur](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/use/browser.mdx), [Vault](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/trust/vault.mdx) et [paiements](https://github.com/n8n-io/nod/blob/nod-v0.10.9/docs/src/content/docs/trust/payments.mdx).
