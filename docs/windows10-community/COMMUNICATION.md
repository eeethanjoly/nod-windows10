# Communication : Nod Windows 10 Community

Ce kit prépare une annonce honnête et des retours ciblés. Il ne constitue pas une annonce publiée.

**Version candidate : `0.10.9-win10.1`, basée sur Nod `0.10.9`.** Adaptation communautaire indépendante, sans approbation ni support officiel de n8n. Le code upstream est sous [Apache-2.0](../../LICENSE), avec ses [mentions](../../NOTICE). Les services tiers gardent leurs conditions et leurs éventuels coûts.

Lire l’[état de qualification](QUALIFICATION.md) avant de reprendre une formulation de ce document. L’installation silencieuse, l’accueil natif et le runtime hors ligne ont été vérifiés avec des données synthétiques. Les modèles, comptes externes, fonctions audio, profils existants, coexistence et désinstallation restent à qualifier. Aucun message à des tiers n’est envoyé par ce kit.

## Annonce courte en français

> Nous préparons **Nod Windows 10 Community `0.10.9-win10.1`**, une adaptation indépendante du projet open source Nod de n8n, destinée à Windows 10 22H2 x64. Le contrôle des types et les constructions des interfaces ont réussi. Des tests ciblés couvrent le démarrage, l’identité communautaire et le packaging. L’installation silencieuse, l’accueil natif et le runtime hors ligne ont été vérifiés avec des données synthétiques. Les modèles, comptes externes, fonctions audio, profils existants, coexistence et désinstallation restent à qualifier. Les connexions aux modèles et aux comptes réels n’ont pas été testées dans ce lot. Ce candidat réutilise des composants de la distribution upstream ; ce n’est pas une reconstruction complète depuis les sources. Nous cherchons d’abord des retours de reproductibilité, avec données fictives et profil séparé. Consultez la matrice de qualification avant tout essai. Cette édition n’est ni publiée ni prise en charge par n8n.

## Short announcement in English

> We are preparing **Nod Windows 10 Community `0.10.9-win10.1`**, an independent adaptation of n8n’s open source Nod project targeting Windows 10 22H2 x64. Server type checking and UI builds pass. Focused tests cover startup, community identity, and packaging. Silent installation, a native welcome window, and the offline runtime have been verified with synthetic data. Models, connected accounts, audio, existing profiles, coexistence, and uninstall still need qualification. Live models and connected accounts were not tested in this work. This candidate reuses upstream distribution components; it is not a complete build from source. We first need reproducibility feedback using synthetic data and a separate profile. Read the qualification matrix before testing. This edition is neither published nor supported by n8n.

## Questions pour une bêta ciblée / Targeted beta questions

Ne demander que les réponses utiles au défaut. Ne pas collecter de numéro de série, nom de machine ou identité personnelle.

Ask only for details relevant to the failure. Do not collect serial numbers, computer names, or personal identities.

| Français                                                                                                                        | English                                                                                                            |
| ------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------ |
| Quelle édition, architecture et build Windows utilisez-vous ? Quelle version de WSL ?                                           | Which Windows edition, architecture, and build do you use? Which WSL version?                                      |
| L’installation puis l’ouverture depuis le menu Démarrer fonctionnent-elles avec un profil jetable ?                             | Do installation and Start menu launch work with a disposable profile?                                              |
| Le runtime démarre-t-il après un démarrage à froid ? Sinon, quelle classe d’erreur est affichée, sans détails privés ?          | Does the runtime start after a cold boot? If not, which error class appears, with private details removed?         |
| Un fichier fictif peut-il être écrit, relu et retrouvé après fermeture puis réouverture ?                                       | Can a synthetic file be written, read, and found after closing and reopening?                                      |
| Le navigateur isolé ouvre-t-il une page de test autorisée et produit-il une capture lisible ?                                   | Does the isolated browser open an approved test page and produce a readable screenshot?                            |
| En présence d’une autre édition de Nod, le profil reste-t-il séparé et le lien `nod://` ouvre-t-il l’édition choisie ?          | With another Nod edition installed, does the profile remain separate, and does `nod://` open the intended edition? |
| L’annulation, la reprise après une erreur et la désinstallation préservent-elles les autres éditions et les données attendues ? | Do cancellation, recovery, and uninstall preserve other editions and the expected data?                            |

Ne connecter un modèle ou un compte externe qu’au cours d’un essai explicitement accepté par son propriétaire. Un test local ne valide pas OAuth, une livraison de message ou une dépense.

Connect a model or external account only for a test explicitly accepted by its owner. A local test does not validate OAuth, message delivery, or spending.

## Faire connaître sans spam / Share without spam

1. Terminer la qualification d’installation et de runtime avant d’inviter un public plus large. Publier les limites et les résultats avec le candidat.
2. Choisir quelques espaces où le sujet est pertinent. Lire leurs règles et demander l’accord des modérateurs si nécessaire.
3. Préparer une seule présentation par espace : problème traité, différence communautaire, limites, licence et lien vers les sources. Aucun message privé non sollicité.
4. Répondre aux questions utiles. Regrouper les doublons et publier une mise à jour seulement lorsqu’un résultat ou un correctif le justifie.

Finish installation and runtime qualification before wider outreach. Use a few relevant communities, follow their rules, and obtain moderator approval where needed. Share one factual introduction per community, avoid unsolicited private messages, and update it only when evidence changes.

## Démonstration à préparer après qualification / Demo after qualification

Préparer une vidéo courte avec un profil jetable, après réussite des étapes correspondantes : ouverture, fichier fictif dans le workspace, navigateur isolé, puis refus ou confirmation d’une action. Ajouter un bandeau avec la version, le caractère communautaire et les fonctions réellement montrées. Un scénario qui nécessite un modèle attend son propre essai réel autorisé.

Utiliser des noms et documents inventés. Masquer bureau, notifications, chemins personnels et onglets privés. Exclure les comptes personnels, paiements et destinataires réels. Ne pas filmer une séquence préparée comme preuve d’une fonction non testée.

After qualification, record launch, a synthetic workspace file, isolated browsing, and an action refusal or confirmation. Show the version and community status. Use a disposable profile, synthetic content, and only features actually verified. A model-dependent scene needs its own authorized live test. Review every frame before sharing.

## Retours et confidentialité / Feedback and privacy

Pour un défaut ordinaire, préparer : version communautaire, build Windows, version WSL, étape précise, résultat attendu, résultat obtenu et reproduction minimale fictive. Commencer par une classe d’erreur ou un code de statut. Éviter les journaux complets et les captures du profil.

Avant tout partage, retirer clés, jetons, cookies, QR codes, adresses, noms, chemins, URL privées, identifiants de conversation et contenu des messages. Remplacer les valeurs par des libellés fixes comme `[chemin]` ou `[compte]`. Relire manuellement : le masquage automatique est imparfait.

Ne pas publier une vulnérabilité ou un rapport contenant des données privées dans une issue publique. La route privée propre au fork doit être activée et affichée avant une bêta externe. Tant qu’elle ne l’est pas, ne pas demander de rapport sensible. Pour un défaut attribuable au projet upstream, suivre sa [politique de sécurité](../../SECURITY.md) ; ses engagements ne valent pas pour ce fork.

For ordinary bugs, provide versions, minimal synthetic steps, expected behavior, actual behavior, and a bounded error class. Remove secrets and private identifiers, then manually review the report. Never post vulnerabilities or private diagnostics publicly. Enable and document the fork’s private reporting route before an external beta. The [upstream security policy](../../SECURITY.md) applies to upstream reports, not community support commitments.

## Références / References

- [Qualification et limites / Qualification and limits](QUALIFICATION.md)
- [Adaptation Windows 10 / Windows 10 adaptation](../src/content/docs/windows/windows-10.md)
- [Confidentialité upstream / Upstream privacy](../src/content/docs/trust/privacy.md)
- [Sources upstream `nod-v0.10.9`](https://github.com/n8n-io/nod/tree/nod-v0.10.9)
