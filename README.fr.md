![Fury's Character Toolset](docs/images/banner.png)

# Fury's Character Toolset

Anciennement Fury's Character Tracker. Son dossier dans AddOns s'appelle toujours `FurysCharacterTracker`.

[English](README.md) | [Deutsch](README.de.md) | **Français** | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

**Site web :** guides, vidéos et nouveautés. [toolset.furyous.me](https://toolset.furyous.me/addons/character.html) (en anglais)

*Traduction automatique du README anglais. En cas de différence, l'original anglais fait foi. L'addon affiche ses textes dans la langue de votre client de jeu.*

**Mention sur l'IA :** Le code de cet addon a été écrit avec l'aide de l'IA, à partir de mes conceptions et de mes directives. Je teste chaque version en jeu sur mes propres personnages avant sa sortie, et j'en assure la maintenance.

<!-- md-only -->
**Tous les personnages de tous vos comptes, au même endroit.**
<!-- /md-only -->

Cet addon met tous vos personnages sur un seul grand tableau. Vous voyez qui a encore des commandes à faire aujourd'hui, quelles recherches sont terminées, combien d'or chacun possède, quelles lignes de compétences sont au maximum, et bien plus. Pas besoin de vous connecter sur chaque personnage pour vérifier. Il lit tout directement dans le jeu, tout seul.

**Vidéo tutoriel :** voyez comment tout fonctionne dans ma vidéo. [La regarder sur YouTube](https://youtube.com/live/-1_m0ytWAD0) (en anglais).

## Ce qu'il vous faut

Il vous faut trois petites bibliothèques. Elles sont gratuites, et l'addon ne se charge pas sans elles. Cherchez chacune dans Minion et installez-la.

- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (version 43 ou plus récente). Elle crée la page de paramètres.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.29.08 ou plus récente). Elle contient l'apparence, les fenêtres contextuelles et les fenêtres de réglages que partagent tous les addons Fury.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 ou plus récente), par votan, Sharlikran et Dack. Elle répartit le travail de l'addon pour que votre jeu reste fluide.

L'addon est conçu pour le clavier et la souris. Il n'est ni conçu ni testé pour le mode manette.

## Vos cinq premières minutes

1. Installez l'addon et les trois bibliothèques, puis lancez le jeu.
2. Connectez-vous sur l'un de vos personnages.
3. Tapez `/fct` dans le chat et appuyez sur Entrée. Le tableau s'ouvre.
4. La première fois, le guide **Commencer ici** s'ouvre aussi. Suivez-le. Cela prend environ deux minutes.
5. Connectez-vous maintenant une fois sur chacun de vos autres personnages. Quelques secondes sur chacun suffisent. Ils apparaissent sur le tableau.

C'est tout. À partir de maintenant, le tableau se met à jour tout seul pendant que vous jouez.

## Le guide « Commencer ici »

Commencer ici est un petit guide avec les vrais interrupteurs de l'addon. Ce que vous réglez dans le guide est vraiment réglé. Il a 6 étapes et prend environ 2 minutes.

- Il s'ouvre tout seul la première fois que vous ouvrez le tableau.
- **Retour**, **Suivant** et **Passer** sont en bas. **Passer** ferme le guide pour de bon, le X seulement pour l'instant. Cliquez sur un point pour aller à une étape.
- Rien ne s'active tout seul. Certains interrupteurs sont marqués **(suggéré)** comme un bon premier essai, mais chacun reste désactivé jusqu'à ce que vous cliquiez dessus.
- La dernière étape montre ce qui est activé et ce qui ne l'est pas.
- La première et la dernière étape ont un bouton pour la vidéo d'introduction.
- Vous le voulez encore ? Cliquez sur **Commencer ici** dans la barre de titre du tableau, ou tapez `/fct start`.

Les 6 étapes :

1. **Bienvenue dans Fury's Character Toolset** : Tous vos personnages sur un seul tableau. Voyez qui a des commandes à faire et quelle recherche est terminée.
2. **Ouvrez-le et remplissez-le** : Le tableau est la fenêtre avec tous vos personnages.
3. **Que reste-t-il à faire aujourd'hui ?** : L'onglet Quotidien y répond. Chaque ligne est un personnage.
4. **Lisez-le, triez-le, faites-en le vôtre** : Les couleurs vous disent ce qui est fini. Un clic ou deux suffisent pour trouver ce qu'il vous faut.
5. **Laissez-le vous prévenir** : L'addon peut écrire une ligne dans le chat quand quelque chose est prêt.
6. **C'est prêt** : Bravo. Voici ce que vous avez activé.

## Comment ouvrir le tableau

- Tapez `/fct` et appuyez sur Entrée.
- Ou définissez une touche : appuyez sur Échap, cliquez sur **Commandes**, puis sur **Fury's Addons**. Sous **Fury's Character Toolset**, cliquez sur la case vide à côté du tableau et appuyez sur une touche. Vous pouvez aussi y définir des touches pour le palmarès et les minuteurs de recherche.
- Tapez `/fct` suivi du nom d'un onglet pour ouvrir cet onglet directement, par exemple `/fct daily` ou `/fct wallet`.

## Comment lire le tableau

Chaque ligne est un personnage. Chaque onglet en haut est un sujet différent.

- **Tuile violette** : au maximum. Plus rien à faire là.
- **Barre derrière un nombre** : où en est la progression. Une barre longue veut dire presque fini.
- **Tiret pâle** : pas encore commencé.
- **Bleu** : quelque chose que vous avez choisi vous-même, comme un rôle.
- **Ambre** : quelque chose vous attend, comme une recherche terminée.

Autres choses possibles :

- Laissez la souris sur une cellule, un titre de colonne, un onglet ou un bouton. Une petite boîte s'affiche et l'explique.
- Cliquez sur un titre de colonne pour trier par celle-ci. Cliquez encore pour inverser l'ordre. Un troisième clic remet votre propre ordre.
- Cliquez sur le nom d'un personnage pour voir tout ce qui est enregistré sur lui.
- Clic droit sur une ligne pour son menu : détails, monter ou descendre, ajouter une note, copier pour Discord, ou le retirer.
- La ligne du bas compte combien de personnages ont chaque colonne au maximum. Sur Bourse et PC et Progression, elle fait la somme.
- Les lignes pâles en bas sont des personnages pas encore lus. Connectez-vous une fois sur eux.
- Tapez dans la case **Rechercher** sous le tableau pour ne montrer que les lignes qui correspondent : un nom, ou n'importe quoi qu'affiche une colonne de cet onglet.
- Faites glisser le bord du tableau pour l'agrandir ou le réduire.

## Ce que montre chaque onglet

- **Vue d'ensemble** : le coup d'œil rapide. Combien de lignes de compétences de chaque type sont au maximum, plus les points de compétence, la recherche, les compagnons, l'équitation, les points de succès et les heures jouées.
- **Classe** : niveau, race, alliance et les trois lignes de compétences de classe qu'utilise chaque personnage. Si vous utilisez les sous-classes, il le montre aussi. Laissez la souris sur une ligne pour voir de quelle classe elle vient. **Build** indique Pure ou Sous-classe. Un build de classe pure obtient la maîtrise de classe. Les sous-classes y renoncent.
- **Armes, Armure, Guildes et AvA, Monde, Artisanat** : le rang de chaque ligne de compétences.
- **Recherche** : traits d'artisanat connus pour Forge, Couture, Travail du bois et Joaillerie, emplacements de recherche utilisés, et le temps avant la fin de la prochaine recherche. Laissez la souris sur un métier pour voir ce qui est en recherche et chaque trait encore manquant. Les minuteurs décomptent pour chaque personnage, pas seulement celui sur lequel vous êtes.
- **Quotidien** : ce que chaque personnage peut encore faire aujourd'hui. Commandes d'artisanat (commencées, prêtes à rendre, ou faites), la prochaine leçon d'équitation, les emplacements de recherche libres, et le premier donjon aléatoire, champ de bataille et match de Récits de Gloires du jour (ils donnent un gros bonus). La ligne au-dessus du tableau montre vos défis journaliers et hebdomadaires. Les commandes sont reconnues dans toutes les langues du jeu.
- **Hebdomadaire** : les classements hebdomadaires. D'abord l'épreuve de la semaine (certaines semaines une arène de groupe) et l'arène de la semaine, nommées comme le jeu les nomme. Puis l'Archive infinie (solo et duo), les champs de bataille, et le palier de récompense de votre campagne d'origine de Cyrodiil. Chaque ligne montre qui a fait quoi cette semaine. La ligne du bas est le meilleur score et la place de votre compte. Un classement garde un score par compte, et les récompenses vont aux 500 premiers. **Ambre** signifie un score hors des 500 premiers, pour que vous sachiez quelle course refaire. La ligne au-dessus décompte jusqu'à la réinitialisation hebdomadaire. Tout s'efface tout seul quand une nouvelle semaine commence.
- **Collections** : recettes, plans d'ameublement, motifs, écriture, équitation, compagnons et temps de jeu.
- **Points de compétence** : où sont vos points de compétence manquants. Éclats célestes (laissez la souris dessus pour voir quelles zones en ont encore), événements de groupe des donjons publics, et rang de Guerre d'Alliance.
- **Bourse et PC** : or, Tel Var, points d'Alliance, bons de commande et place dans le sac par personnage, avec les totaux. Aussi les points de champion dépensés dans chaque arbre. La ligne au-dessus montre votre banque et ce que tout le compte partage, comme les cristaux de transmutation, les clés des Indomptables, les sceaux d'aspiration et les gemmes à couronnes.
- **Progression** : ce que chaque personnage a gagné sur les 7 et 30 derniers jours : or, heures jouées, points de compétence, points de succès et traits. L'addon enregistre une ligne pour chaque jour où vous jouez un personnage, donc les nombres apparaissent à partir de votre deuxième jour.
- **Rôles et équipement** : cliquez sur une cellule bleue pour choisir un rôle (Tank, Soigneur, DPS, deux au choix, ou les trois), le type d'équipement pour le DPS et pour le tank ou soigneur (Ensemble d'épreuve, Ensemble fabriqué, Ensemble de zone, Mixte, Aucun) et une race prévue. **Porté** montre les ensembles que le personnage portait la dernière fois qu'il a été lu (laissez la souris dessus pour voir chaque emplacement). **Note** sert à tout ce que vous voulez retenir.

## Les boutons sous le tableau

- **Minuteurs de recherche** (`/fct timers`, ou une touche) : chaque recherche en cours, une ligne chacune, la plus proche d'abord. Les recherches terminées et les emplacements libres sont en haut, en ambre.
- **Palmarès** (`/fct brag`, ou une touche) : vos meilleurs nombres sur un seul écran, fait pour une capture d'écran. Heures jouées, points de champion, points de compétence, lignes de compétences au maximum, traits recherchés, grands maîtres artisans, écriture, compagnons, équitation, objets d'ensemble, styles de tenue, et les rôles que vous jouez sur chaque classe.
- **Copier pour Discord** : l'onglet que vous regardez, en texte. Il s'ouvre déjà sélectionné. Appuyez sur Ctrl+C, puis collez-le n'importe où. Pour un seul personnage, faites un clic droit sur sa ligne.
- **Exporter vers Excel** (`/fct export`) : voir Outils Windows plus bas.
- **Lire ce personnage** (`/fct scan`) : relit tout de suite le personnage sur lequel vous êtes.

## Vos autres comptes

La liste déroulante en bas à gauche du tableau, sous les lignes, choisit quel compte et quel serveur vous regardez. Chaque compte qui joue sur ce PC enregistre dans le même fichier, donc chacun apparaît après s'être connecté une fois avec l'addon activé. Un autre compte montre ce qu'il a enregistré la dernière fois qu'il s'est déconnecté.

**Vous jouez avec deux fenêtres de jeu à la fois ?** Le jeu garde un seul fichier enregistré par addon pour tout le PC. Chaque fenêtre de jeu le lit à la connexion et l'écrit à la déconnexion, donc celle qui enregistre en dernier l'emporte. La progression de l'autre fenêtre depuis sa connexion est perdue. C'est vrai pour tout addon qui enregistre entre comptes. Laissez une fenêtre se déconnecter avant que l'autre se connecte.

## Alertes

L'addon peut vous prévenir dans le chat quand une recherche se termine ou qu'une leçon d'équitation est disponible, sur n'importe quel personnage de n'importe quel compte sur ce PC. Il peut aussi vous donner une ligne à la connexion avec tout ce qui s'est terminé pendant votre absence. Elles sont désactivées au départ. Activez-les dans le guide Commencer ici ou dans les réglages. `/fct alerts on` et `/fct alerts off` activent ou désactivent les deux alertes ensemble. Avec plusieurs comptes, les réglages permettent aussi de choisir quels comptes figurent dans ces lignes.

## Réglages

Ouvrez-les avec l'engrenage en haut du tableau, ou Réglages > Extensions > Fury's Character Toolset, ou `/fct settings`. Chaque fonction a sa boîte. Cliquez sur une boîte pour l'ouvrir.

- **Alertes pendant le jeu** : les alertes de recherche et d'équitation, le résumé à la connexion, et leur niveau de bavardage. Avec plus d'un compte sur ce PC, une case à cocher par compte : un compte que vous décochez est laissé hors des alertes et du résumé, et reste sur le tableau.
- **Tableau** : ouvrir le tableau à chaque connexion, et remettre chaque fenêtre au milieu de l'écran.
- **Onglets à suivre** : décochez un onglet que vous n'utilisez jamais. Il quitte le tableau, et après un rechargement l'addon cesse de lire ce dont seul cet onglet a besoin. Chaque onglet est activé au départ.
- **Personnages à suivre** : décochez un personnage que vous ne voulez pas sur le tableau. Il n'est pas lu quand vous vous y connectez. Chaque personnage est activé au départ.
- **Outils Windows** : obtenir les outils, exporter vers Excel, et le fonctionnement de la visionneuse hors ligne.
- **Messages du chat** : combien de lignes les addons de Fury écrivent dans le chat : Tout, Important seulement, ou Aucun.
- **Thème** : le thème de Fury (bleu marine et violet) ou le thème ESO (l'apparence du jeu). Il vaut pour tous les addons de Fury à la fois et s'affiche après un rechargement.
- **Tuiles du Command Center** : seulement si Fury's Command Center est installé. Indique où les tuiles de cet addon s'activent.

## Outils Windows (facultatif, téléchargement séparé)

La visionneuse hors ligne et l'export vers Excel fonctionnent hors du jeu, ils ne sont donc pas dans le téléchargement de l'addon. Ils sont dans [Fury's Tools](https://toolset.furyous.me/windows-tools/), un seul programme Windows gratuit pour tous les addons de Fury. Vous n'en avez pas besoin pour utiliser le tableau.

1. En jeu, cliquez sur **Obtenir Fury's Tools** dans les réglages, ou tapez `/fct tools`. Le jeu demande avant d'ouvrir votre navigateur.
2. Lancez Fury's Tools et activez **Character Toolset**. Chaque outil y est désactivé au départ.
3. Le jeu n'enregistre que quand vous vous déconnectez ou tapez /reloadui. Faites l'un des deux d'abord.

**Visionneuse hors ligne.** Cliquez sur **Open board** dans Fury's Tools. Le même tableau s'ouvre dans votre navigateur web, jeu fermé, pour chaque compte et serveur sur ce PC. Il a chaque onglet, Commencer ici, les minuteurs de recherche, le palmarès, les détails et Copier pour Discord.

**Export vers Excel.** La façon simple : cliquez sur **Export to Excel** dans Fury's Tools. L'autre façon : activez-y une fois **Character Toolset Auto Export**. Ensuite, cliquez sur **Exporter vers Excel** sur le tableau. L'interface se recharge, et quelques secondes plus tard `ESO Characters.csv` se trouve dans Documents\Elder Scrolls Online, une ligne par personnage pour chaque compte.

Sur Mac, ou sans les outils : les lignes d'export sont dans le fichier de données enregistrées, sous forme de lignes commençant par `FCT|`, séparées par des tabulations.

## Commandes

- `/fct` ouvre ou ferme le tableau
- `/fct start` le guide Commencer ici
- `/fct guide` comment fonctionne le tableau, en une page
- `/fct daily`, `/fct wallet` et ainsi de suite : ouvre cet onglet (`traits` pour Recherche, `points` pour Points de compétence, `sets` pour Rôles et équipement)
- `/fct brag` le palmarès
- `/fct timers` la fenêtre des minuteurs de recherche
- `/fct research` emplacements et minuteurs de recherche, dans le chat
- `/fct unread` les personnages jamais lus, lus par une ancienne version, ou pas lus depuis 7 jours (`/fct unread 30` pour 30 jours)
- `/fct alerts on` ou `off` les alertes de recherche et d'équitation
- `/fct scan` relire ce personnage maintenant
- `/fct export` exporter vers Excel
- `/fct settings` la page de paramètres
- `/fct tools` obtenir Fury's Tools pour Windows
- `/fct ids` les numéros d'ID du jeu pour les lignes de compétences suivies et les quêtes de compagnons (pour les traducteurs)

## Questions

**Un personnage manque.** Connectez-vous une fois sur lui avec l'addon activé. Si vous l'avez retiré avant, réactivez-le dans réglages de Character Toolset > Personnages à suivre.

**Les nombres sont anciens.** Un personnage ne se met à jour que quand vous vous connectez sur lui. Les minuteurs de recherche et d'équitation continuent de décompter pour tous.

**Comment sont comptés les points de compétence ?** Les points dépensés, comme le jeu les compte (les compétences de sous-classe coûtent le double), plus les points pas encore dépensés. Le maximum possible est 586.

**Ma ligne Vampire ou Loup-garou a disparu en jeu mais est toujours sur le tableau.** Le jeu cache ces lignes quand vous êtes guéri, donc le tableau garde le meilleur rang qu'il ait jamais vu.

**Pourquoi Guerre d'Alliance ne montre qu'une ligne ?** Elle montre Assaut. Soutien progresse avec. De la même façon, Antiquités montre Excavation, et Divination progresse avec.

**Quand un compagnon compte-t-il ?** Le compagnon est partagé par tout votre compte, mais chaque personnage doit terminer la première quête du compagnon pour l'utiliser. Il compte une fois cette quête faite sur ce personnage, ou une fois que vous avez appelé ce compagnon sur ce personnage. Le niveau et la relation sont enregistrés pendant que le compagnon est présent.

**Que montre Porté ?** Ce que le personnage portait la dernière fois qu'il a été lu. L'addon ne change jamais votre équipement.

**Que compte Épreuves ?** Les quêtes d'épreuve rendues au cours des 7 derniers jours.

**Écriture et motifs ?** Écriture compte les grimoires et scripts connus. Motifs compte les styles connus en entier, avec le décompte du jeu lui-même. Il peut y avoir un ou deux d'écart avec les addons d'artisanat qui comptent les chapitres à la main.

**Est-ce que ça fonctionne dans ma langue ?** Oui. Les lignes de compétences, les commandes et les quêtes de compagnons sont reconnues par les numéros d'ID du jeu lui-même, donc cela fonctionne dans toutes les langues du jeu. Les noms sur le tableau sont en anglais.

**J'ai renommé un personnage.** Il garde sa ligne. Pour enlever un personnage supprimé, faites un clic droit dessus et choisissez Retirer.

**Est-ce que ça ralentit mon jeu ?** Il lit tout une fois après la connexion, puis seulement ce qui a changé. Il ne lit jamais pendant un combat, et une série de changements compte pour un seul.

## Facultatif : Fury's Command Center

Avec [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) installé, cet addon affiche des nombres sur la barre du Command Center et une carte dans sa fenêtre. Les commandes ouvertes aujourd'hui et les défis journaliers restants sont activés dès le départ. **Prêt pour vous** (activez-le dans les réglages du Command Center) compte les personnages avec un emplacement de recherche libre, les leçons d'équitation disponibles, les récompenses quotidiennes en attente, les personnages avec des points de compétence à dépenser, et les hebdomadaires restantes. Laissez la souris dessus pour voir la liste. Avec la boîte de réception du Command Center activée, les alertes de recherche et d'équitation y laissent aussi une ligne.

## Données enregistrées

`SavedVariables\FurysCharacterTracker.lua`. Un seul fichier pour tout votre PC, séparé pour NA et EU. Rien ne quitte votre PC.

## Plus de Fury

- [Fury's Account Sync](https://www.esoui.com/downloads/info5106.html) : alignez vos autres comptes de ce PC sur votre compte principal : réglages, touches, réglages d'addons et builds.
- [Fury's Addon Test Bench](https://www.esoui.com/downloads/info5329-FurysAddonTestBench.html) (alpha) : pour les auteurs d'addons et les curieux : quel addon provoque des erreurs, et lequel coûte du temps.
- [Fury's Armory Toolset](https://www.esoui.com/downloads/info5236-FurysArmory.html) : plus de builds que l'arsenal n'a d'emplacements : des variations illimitées de compétences, barres, attributs, équipement et points de champion, chargées avec une liste de contrôle pas à pas.
- [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) : une petite bande de compteurs en direct venant de tous vos addons Fury (candidatures, alertes de banque, commandes, place dans le sac et plus), et une fenêtre avec une carte pour chacun.
- [Fury's DPS Toolset](https://www.esoui.com/downloads/info5271-FurysDPSToolset.html) (bêta) : pour les DPS : une barre de rotation qui montre votre prochaine compétence, une relecture de votre rotation après chaque combat, et deux feuilles qui disent quoi corriger en premier.
- [Fury's Guild Toolset](https://www.esoui.com/downloads/info5063.html) : la boîte à outils d'un officier : alertes de banque, rapports sur les membres et l'inactivité, totaux hebdomadaires du marchand, tombolas, inscriptions aux événements et recrutement.
- [Fury's Healer Toolset](https://www.esoui.com/downloads/info5265.html) (bêta) : pour les soigneurs : les bonus de groupe d'un coup d'œil, des alertes pour ce dont le groupe a besoin, et une analyse de chaque combat et de chaque mort.
- [Fury's Inventory Toolset](https://www.esoui.com/downloads/info5099.html) : chaque objet que vous possédez dans une seule liste, sur tous vos personnages, la banque et vos maisons, avec export vers Excel.
- [Fury's Quality of Life](https://www.esoui.com/downloads/info5115.html) : un addon plein de petites aides : des corvées faites pour vous, des alertes à temps, moins de fenêtres de confirmation, vos propres barres et fenêtres, et un chat qui a de la mémoire.
- [Fury's Tank Toolset](https://www.esoui.com/downloads/info5134-FurysTankTools.html) : pour les tanks : un avertissement quand votre cible n'est pas provoquée, une liste de provocations avec minuteurs, une jauge, votre atténuation face aux plafonds, et un bilan complet de chaque combat enregistré.

Tous gratuits sur ESOUI et dans Minion.

<!-- md-only -->
## Téléchargements

- L'addon : [ESOUI](https://www.esoui.com/downloads/info5078.html) ou Minion.
- La visionneuse hors ligne et l'export Excel : [Fury's Tools](https://toolset.furyous.me/windows-tools/), un programme Windows gratuit pour tous les addons Fury.

## Licence

Licence : libre d'utilisation et de partage à des fins non commerciales sous la [PolyForm Noncommercial License 1.0.0](LICENSE). La vente, ou toute autre utilisation commerciale, nécessite une licence séparée de ma part : ouvrez une issue ici sur GitHub ou envoyez-moi un message privé sur ESOUI.

## Disclaimer

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
