// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Tap & Drag Games : Kids';

  @override
  String get homeTitleLine1 => 'Touche et Glisse';

  @override
  String get homeTitleLine2 => 'Jeux';

  @override
  String get homeTitleSemantics => 'Jeux à toucher et glisser';

  @override
  String get homePlayGames => 'Jouer';

  @override
  String get homeRewards => 'Récompenses';

  @override
  String get rewardsTitle => 'Mes récompenses';

  @override
  String get rewardsGemsSaved => 'gemmes gardées';

  @override
  String rewardsStarsToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étoiles aujourd\'hui',
      one: '1 étoile aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String rewardsStarsPerGem(int points) {
    return 'Toutes les $points étoiles = 1 gemme';
  }

  @override
  String rewardsFreePlaysPerDay(int count) {
    return '$count parties gratuites par jeu chaque jour';
  }

  @override
  String get rewardsYay => 'Youpi !';

  @override
  String get hubTitle => 'Touche et Glisse';

  @override
  String get hubSubtitle => 'Choisis un jeu et joue !';

  @override
  String get filterTap => 'Toucher';

  @override
  String get filterDrag => 'Glisser';

  @override
  String get filterFavorites => 'Favoris';

  @override
  String get interactionTap => 'Toucher';

  @override
  String get interactionDrag => 'Glisser';

  @override
  String get interactionTapDrag => 'Toucher + Glisser';

  @override
  String get favoriteAdd => 'Ajouter aux favoris';

  @override
  String get favoriteRemove => 'Retirer des favoris';

  @override
  String freePlaysLeftToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count parties gratuites aujourd\'hui',
      one: 'Encore 1 partie gratuite aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get play => 'Jouer';

  @override
  String get resting => 'En pause';

  @override
  String get favoritesEmpty =>
      'Touche un cœur pour garder tes jeux préférés ici !';

  @override
  String get back => 'Retour';

  @override
  String get settings => 'Réglages';

  @override
  String gemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gemmes',
      one: '1 gemme',
    );
    return '$_temp0';
  }

  @override
  String get restingTitle => 'Ce jeu se repose';

  @override
  String get restingBody => 'Essaie un autre jeu pour l\'instant !';

  @override
  String get oops => 'Oups !';

  @override
  String get startFailedBody => 'Un problème est survenu. Réessaie.';

  @override
  String get backToGames => 'Retour aux jeux';

  @override
  String get ok => 'OK';

  @override
  String get freePlaysToday => 'Parties gratuites aujourd\'hui';

  @override
  String freePlaysRemaining(int remaining, int total) {
    return 'Encore $remaining sur $total';
  }

  @override
  String get comeBackTomorrow =>
      'Reviens demain pour d\'autres parties gratuites !';

  @override
  String get gameRestingNow => 'Ce jeu se repose en ce moment';

  @override
  String get start => 'Commencer';

  @override
  String get pause => 'Pause';

  @override
  String get paused => 'En pause';

  @override
  String get keepPlaying => 'Continuer';

  @override
  String get soundOn => 'Son activé';

  @override
  String get soundOff => 'Son coupé';

  @override
  String get games => 'Jeux';

  @override
  String get progressSaved => 'Tes étoiles et gemmes sont gardées.';

  @override
  String get cheerAmazing => 'Génial !';

  @override
  String get cheerGreat => 'Bravo !';

  @override
  String get cheerNice => 'Bien joué !';

  @override
  String scoreToEarnGem(int points) {
    return 'Marque $points pour gagner une gemme !';
  }

  @override
  String youEarnedGems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tu as gagné $count gemmes !',
      one: 'Tu as gagné 1 gemme !',
    );
    return '$_temp0';
  }

  @override
  String get myGems => 'Mes gemmes';

  @override
  String get again => 'Encore';

  @override
  String get freePlaysDone =>
      'Les parties gratuites sont finies pour aujourd\'hui.';

  @override
  String get creditBy => 'par';

  @override
  String get settingsSoundSection => 'Son et toucher';

  @override
  String get settingsSoundEffects => 'Effets sonores';

  @override
  String get settingsMusic => 'Musique';

  @override
  String get settingsVibration => 'Vibration';

  @override
  String get settingsLookSection => 'Apparence';

  @override
  String get settingsTheme => 'Thème';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeSystem => 'Auto';

  @override
  String get settingsGentleMotion => 'Mouvements doux';

  @override
  String get settingsGentleMotionHint => 'moins d\'animations rebondissantes';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsPlaySection => 'Jeu';

  @override
  String get settingsLittleKid => 'Mode tout-petits';

  @override
  String get settingsLittleKidHint =>
      'plus lent, plus grand, manches plus longues';

  @override
  String get settingsHowToPlay => 'Comment jouer';

  @override
  String get settingsHowToPlayHint => 'un petit guide en images';

  @override
  String get done => 'Terminé';

  @override
  String get htpPickTitle => 'Choisis un jeu';

  @override
  String get htpPickBody =>
      'Touche la carte d\'un jeu, puis appuie sur Commencer.';

  @override
  String get htpTapTitle => 'Jeux à toucher';

  @override
  String get htpTapBody => 'Touche vite les choses qui bougent !';

  @override
  String get htpDragTitle => 'Jeux à glisser';

  @override
  String get htpDragBody =>
      'Garde le doigt sur un objet, fais-le glisser et lâche-le au bon endroit.';

  @override
  String get htpStarsTitle => 'Étoiles et gemmes';

  @override
  String htpStarsBody(int points) {
    return 'Chaque bon geste te donne des étoiles. Toutes les $points étoiles deviennent 1 gemme !';
  }

  @override
  String get htpFreeTitle => 'Parties gratuites';

  @override
  String htpFreeBody(int count) {
    return 'Chaque jeu se joue $count fois par jour. Une partie compte après 1 minute de jeu. Reviens demain pour rejouer !';
  }

  @override
  String get htpFavTitle => 'Garde tes favoris';

  @override
  String get htpFavBody =>
      'Touche le cœur d\'un jeu pour le retrouver vite dans Favoris.';

  @override
  String get htpNext => 'Suivant';

  @override
  String get htpLetsPlay => 'On joue !';

  @override
  String htpStep(int current, int total) {
    return 'Étape $current sur $total';
  }

  @override
  String get close => 'Fermer';

  @override
  String get gameNotInHere => 'Pas ici !';

  @override
  String get gameWrongShape => 'Mauvaise forme !';

  @override
  String get gameTryAgain => 'Essaie encore !';

  @override
  String get gameNotHere => 'Pas ici !';

  @override
  String get gameNotThisOne => 'Pas celle-là !';

  @override
  String get gameSoClose => 'Presque !';

  @override
  String get gamePerfect => 'Parfait !';

  @override
  String get gameOtherBucket => 'L\'autre seau !';

  @override
  String get gameShoot => 'Tire !';

  @override
  String get gameTidyUp => 'On range !';

  @override
  String get gameToys => 'Jouets';

  @override
  String get gameBooks => 'Livres';

  @override
  String get gameClothes => 'Habits';

  @override
  String gameOnlyLabel(String bin) {
    String _temp0 = intl.Intl.selectLogic(bin, {
      'toys': 'Que des jouets !',
      'books': 'Que des livres !',
      'other': 'Que des habits !',
    });
    return '$_temp0';
  }

  @override
  String get gameToyBox => 'JOUETS';

  @override
  String get gameApples => 'Pommes';

  @override
  String get gameBananas => 'Bananes';

  @override
  String get gameOranges => 'Oranges';

  @override
  String gameCrateFor(String fruit) {
    String _temp0 = intl.Intl.selectLogic(fruit, {
      'apples': 'Cette caisse est pour les pommes !',
      'bananas': 'Cette caisse est pour les bananes !',
      'other': 'Cette caisse est pour les oranges !',
    });
    return '$_temp0';
  }

  @override
  String get gameOrder => 'Commande';

  @override
  String get gameFind => 'Trouve';

  @override
  String get gameMatchShapes => 'Assortis les formes !';

  @override
  String get gameMatchSocks => 'Assortis les chaussettes !';

  @override
  String get gameFindTwin => 'Trouve sa jumelle !';

  @override
  String get gameWatchBall => 'Regarde la balle !';

  @override
  String get gameKeepWatching => 'Regarde bien...';

  @override
  String get gameWhereBall => 'Où est la balle ?';

  @override
  String get gameFoundIt => 'Trouvée !';

  @override
  String get gameItWasHere => 'Elle était là !';

  @override
  String get gameGreatPattern => 'Super motif !';

  @override
  String get gameWhatNext => 'Et ensuite ?';

  @override
  String progClean(int percent) {
    return '$percent % propre';
  }

  @override
  String progBalloons(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ballons',
      one: '1 ballon',
    );
    return '$_temp0';
  }

  @override
  String progBalls(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count balles',
      one: '1 balle',
    );
    return '$_temp0';
  }

  @override
  String progTreasures(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trésors',
      one: '1 trésor',
    );
    return '$_temp0';
  }

  @override
  String progBaskets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paniers',
      one: '1 panier',
    );
    return '$_temp0';
  }

  @override
  String progBlooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fleurs',
      one: '1 fleur',
    );
    return '$_temp0';
  }

  @override
  String progButterflies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count papillons',
      one: '1 papillon',
    );
    return '$_temp0';
  }

  @override
  String progFireflies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lucioles',
      one: '1 luciole',
    );
    return '$_temp0';
  }

  @override
  String progFound(int count) {
    return '$count trouvées';
  }

  @override
  String progMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repas',
      one: '1 repas',
    );
    return '$_temp0';
  }

  @override
  String progChicks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poussins',
      one: '1 poussin',
    );
    return '$_temp0';
  }

  @override
  String progFlowers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fleurs',
      one: '1 fleur',
    );
    return '$_temp0';
  }

  @override
  String progOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commandes',
      one: '1 commande',
    );
    return '$_temp0';
  }

  @override
  String progScoops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count boules',
      one: '1 boule',
    );
    return '$_temp0';
  }

  @override
  String progGemsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gemmes',
      one: '1 gemme',
    );
    return '$_temp0';
  }

  @override
  String progPatterns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count motifs',
      one: '1 motif',
    );
    return '$_temp0';
  }

  @override
  String progSaved(int count) {
    return '$count sauvés';
  }

  @override
  String progLadybugs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coccinelles',
      one: '1 coccinelle',
    );
    return '$_temp0';
  }

  @override
  String progCrossed(int count) {
    return '$count traversées';
  }

  @override
  String progPearls(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perles',
      one: '1 perle',
    );
    return '$_temp0';
  }

  @override
  String progYummyFish(int count) {
    return '$count bons poissons';
  }

  @override
  String progFish(int count) {
    return '$count poissons';
  }

  @override
  String progShooed(int count) {
    return '$count chassés';
  }

  @override
  String progDrops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gouttes',
      one: '1 goutte',
    );
    return '$_temp0';
  }

  @override
  String progLanded(int count) {
    return '$count atterrissages';
  }

  @override
  String progShapes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count formes',
      one: '1 forme',
    );
    return '$_temp0';
  }

  @override
  String progPairs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paires',
      one: '1 paire',
    );
    return '$_temp0';
  }

  @override
  String progTidied(int count) {
    return '$count rangés';
  }

  @override
  String progTurtles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tortues sauvées',
      one: '1 tortue sauvée',
    );
    return '$_temp0';
  }

  @override
  String progStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étoiles',
      one: '1 étoile',
    );
    return '$_temp0';
  }

  @override
  String progWakeUps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count réveils',
      one: '1 réveil',
    );
    return '$_temp0';
  }

  @override
  String progWatered(int count) {
    return '$count arrosées';
  }

  @override
  String get gamePondFishName => 'Pêche à l\'étang';

  @override
  String get gamePondFishGoal => 'Touche les poissons pour les attraper !';

  @override
  String get gamePondFishHowTo =>
      'Touche un poisson qui nage pour le mettre dans le panier.';

  @override
  String get gameFlowerBasketName => 'Panier de fleurs';

  @override
  String get gameFlowerBasketGoal =>
      'Cueille les fleurs quand elles s\'ouvrent !';

  @override
  String get gameFlowerBasketHowTo =>
      'Attends qu\'un bouton s\'ouvre, puis touche la fleur.';

  @override
  String get gameStarCollectorName => 'Attrape-étoiles';

  @override
  String get gameStarCollectorGoal => 'Ramasse les étoiles qui scintillent !';

  @override
  String get gameStarCollectorHowTo =>
      'Touche les étoiles. Les grandes étoiles dorées sont très spéciales !';

  @override
  String get gamePenguinFeastName => 'Festin du pingouin';

  @override
  String get gamePenguinFeastGoal => 'Nourris le bébé pingouin affamé !';

  @override
  String get gamePenguinFeastHowTo =>
      'Touche un poisson qui saute pour l\'envoyer au pingouin.';

  @override
  String get gameFireflyName => 'Attrape-lucioles';

  @override
  String get gameFireflyGoal => 'Illumine le jardin de nuit !';

  @override
  String get gameFireflyHowTo =>
      'Touche les lucioles brillantes avant qu\'elles s\'envolent.';

  @override
  String get gameBeachTreasuresName => 'Trésors de la plage';

  @override
  String get gameBeachTreasuresGoal =>
      'Trouve des coquillages et des étoiles de mer !';

  @override
  String get gameBeachTreasuresHowTo =>
      'Touche les trésors sur le sable. Les coquillages dorés sont très spéciaux !';

  @override
  String get gameRaindropName => 'Gouttes arc-en-ciel';

  @override
  String get gameRaindropGoal => 'Remplis le bocal pour un ami assoiffé !';

  @override
  String get gameRaindropHowTo =>
      'Touche les gouttes qui tombent pour remplir le bocal.';

  @override
  String get gameRocketLaunchName => 'Décollage';

  @override
  String get gameRocketLaunchGoal => 'Pose les fusées sur la planète !';

  @override
  String get gameRocketLaunchHowTo =>
      'Quand la flèche vise la planète, touche pour décoller !';

  @override
  String get gameBalloonParadeName => 'Parade de ballons';

  @override
  String get gameBalloonParadeGoal => 'Éclate les ballons qui flottent !';

  @override
  String get gameBalloonParadeHowTo =>
      'Touche les ballons avant qu\'ils s\'envolent.';

  @override
  String get gameBusyBeeName => 'Jardin des abeilles';

  @override
  String get gameBusyBeeGoal => 'Aide les abeilles à faire fleurir !';

  @override
  String get gameBusyBeeHowTo =>
      'Touche une abeille quand elle visite un bouton pour faire éclore la fleur.';

  @override
  String get gameHatchChickName => 'Éclos, poussin';

  @override
  String get gameHatchChickGoal => 'Aide les poussins à éclore !';

  @override
  String get gameHatchChickHowTo =>
      'Touche plusieurs fois l\'œuf qui bouge pour aider le poussin à sortir.';

  @override
  String get gameLadybugName => 'Coccinelles sur la feuille';

  @override
  String get gameLadybugGoal => 'Aide les coccinelles à s\'envoler !';

  @override
  String get gameLadybugHowTo =>
      'Touche une coccinelle qui marche pour l\'aider à voler. Les dorées sont très spéciales !';

  @override
  String get gameBasketballName => 'Défi panier de basket';

  @override
  String get gameBasketballGoal => 'Marque des paniers avec la flèche !';

  @override
  String get gameBasketballHowTo =>
      'Quand la flèche vise un panier, touche Tire !';

  @override
  String get gameGemMineName => 'Trouve la gemme';

  @override
  String get gameGemMineGoal => 'Casse les caisses pour trouver la gemme !';

  @override
  String get gameGemMineHowTo =>
      'Touche les caisses avec le marteau. Celle qui ressemble au panneau cache la gemme !';

  @override
  String get gameCupShuffleName => 'Le jeu des gobelets';

  @override
  String get gameCupShuffleGoal => 'Trouve la balle sous le gobelet !';

  @override
  String get gameCupShuffleHowTo =>
      'Regarde la balle, suis son gobelet, puis touche là où elle se cache.';

  @override
  String get gamePatternEggsName => 'Chasse aux œufs';

  @override
  String get gamePatternEggsGoal => 'Trouve l\'œuf qui vient ensuite !';

  @override
  String get gamePatternEggsHowTo =>
      'Regarde la suite d\'œufs, puis touche l\'œuf qui vient après.';

  @override
  String get gameCleanRoomName => 'Range ma chambre';

  @override
  String get gameCleanRoomGoal =>
      'Range les jouets, les livres et les habits !';

  @override
  String get gameCleanRoomHowTo =>
      'Touche un objet en désordre pour le ranger, ou passe à Glisser et ramène-le à sa place.';

  @override
  String get gameButterflyName => 'Attrape-papillons';

  @override
  String get gameButterflyGoal => 'Guide les papillons vers leur jardin !';

  @override
  String get gameButterflyHowTo =>
      'Touche un papillon qui volette pour l\'envoyer au jardin.';

  @override
  String get gameWakeOwlsName => 'Réveillez-vous, hiboux';

  @override
  String get gameWakeOwlsGoal => 'Réveille les hiboux endormis !';

  @override
  String get gameWakeOwlsHowTo =>
      'Touche un hibou qui dort pour le réveiller et le voir voler.';

  @override
  String get gameTurtleRescueName => 'Sauvetage des tortues';

  @override
  String get gameTurtleRescueGoal =>
      'Aide les bébés tortues à rejoindre le récif !';

  @override
  String get gameTurtleRescueHowTo =>
      'Touche un bébé tortue et il nagera jusqu\'au récif de corail.';

  @override
  String get gamePearlDiverName => 'Pêcheur de perles';

  @override
  String get gamePearlDiverGoal => 'Ramasse les perles des coquillages !';

  @override
  String get gamePearlDiverHowTo =>
      'Quand un coquillage s\'ouvre et montre sa perle, touche-le !';

  @override
  String get gameIceCreamName => 'Attrape la glace';

  @override
  String get gameIceCreamGoal => 'Attrape les boules qui tombent !';

  @override
  String get gameIceCreamHowTo =>
      'Fais glisser le cornet à gauche et à droite pour attraper chaque boule.';

  @override
  String get gameJellyfishName => 'Méduses lumineuses';

  @override
  String get gameJellyfishGoal => 'Sauve le bébé plongeur des méduses !';

  @override
  String get gameJellyfishHowTo =>
      'Fais glisser chaque méduse lumineuse hors de l\'écran pour éclairer la mer.';

  @override
  String get gameBouncyBallsName => 'Balles rebondissantes';

  @override
  String get gameBouncyBallsGoal => 'Mets chaque balle dans son seau !';

  @override
  String get gameBouncyBallsHowTo =>
      'Attrape une balle qui rebondit et lâche-la dans le seau de la même couleur.';

  @override
  String get gameFruitMarketName => 'Marché aux fruits';

  @override
  String get gameFruitMarketGoal => 'Trie les fruits dans les bonnes caisses !';

  @override
  String get gameFruitMarketHowTo =>
      'Fais glisser chaque fruit dans sa caisse pour remplir la commande.';

  @override
  String get gameTidyUpName => 'L\'heure du rangement';

  @override
  String get gameTidyUpGoal => 'Range les jouets, les livres et les habits !';

  @override
  String get gameTidyUpHowTo =>
      'Fais glisser chaque objet vers l\'endroit avec son étiquette.';

  @override
  String get gameShapeBoxName => 'Boîte à formes';

  @override
  String get gameShapeBoxGoal => 'Mets chaque forme dans son trou !';

  @override
  String get gameShapeBoxHowTo =>
      'Fais glisser les cercles, carrés et triangles dans les bons trous.';

  @override
  String get gameSockPairsName => 'Paires de chaussettes';

  @override
  String get gameSockPairsGoal => 'Trouve la jumelle de chaque chaussette !';

  @override
  String get gameSockPairsHowTo =>
      'Fais glisser chaque chaussette dans le tiroir avec sa jumelle.';

  @override
  String get gameWaterPlantsName => 'Arrose les plantes';

  @override
  String get gameWaterPlantsGoal =>
      'Arrose les plantes assoiffées pour qu\'elles fleurissent !';

  @override
  String get gameWaterPlantsHowTo =>
      'Fais glisser l\'arrosoir au-dessus d\'une plante assoiffée et garde-le là.';

  @override
  String get gameFeedPenguinName => 'Nourris le pingouin';

  @override
  String get gameFeedPenguinGoal =>
      'Donne au pingouin tous les poissons qu\'il veut !';

  @override
  String get gameFeedPenguinHowTo =>
      'Fais glisser les poissons du seau jusqu\'au pingouin affamé.';

  @override
  String get gamePondPathName => 'Le chemin de l\'étang';

  @override
  String get gamePondPathGoal =>
      'Construis un chemin de pierres pour la grenouille !';

  @override
  String get gamePondPathHowTo =>
      'Fais glisser chaque pierre dans le trou de la même forme.';

  @override
  String get gameSleepingMonsterName => 'Ne réveille pas le monstre';

  @override
  String get gameSleepingMonsterGoal =>
      'Chasse les petits avant qu\'ils réveillent papa !';

  @override
  String get gameSleepingMonsterHowTo =>
      'Fais glisser les bébés monstres hors de l\'écran avant qu\'ils touchent le monstre endormi.';

  @override
  String get filterOthers => 'Autres';

  @override
  String get moreGamesSoon => 'D\'autres jeux arrivent bientôt !';

  @override
  String get gameTryAnother => 'Essaie un autre endroit !';

  @override
  String get gameWrongColor => 'Même couleur, stp !';

  @override
  String get gameColorMatch => 'Les couleurs !';

  @override
  String get gameRecycle => 'On recycle !';

  @override
  String get gameNotHungry => 'Pas mon goûter !';

  @override
  String get gameSnackTime => 'C\'est l\'heure du goûter !';

  @override
  String get gameTooWarm => 'Trop chaud pour ça !';

  @override
  String get gameTooCold => 'Trop froid pour ça !';

  @override
  String get gameSummerWinter => 'Été ou hiver ?';

  @override
  String get gameSummer => 'Été';

  @override
  String get gameWinter => 'Hiver';

  @override
  String get gameThatsNight => 'Ça, c\'est la nuit !';

  @override
  String get gameThatsDay => 'Ça, c\'est le jour !';

  @override
  String get gameDayNight => 'Jour ou nuit ?';

  @override
  String get gameParkCars => 'Gare les voitures !';

  @override
  String get gameMailTime => 'Distribue le courrier !';

  @override
  String get gameTooSmall => 'Celui-là est petit !';

  @override
  String get gameTooBig => 'Celui-là est grand !';

  @override
  String get gameBigSmall => 'Grand ou petit ?';

  @override
  String get gameBig => 'GRAND';

  @override
  String get gameSmall => 'petit';

  @override
  String get gameFindShadow => 'Trouve les ombres !';

  @override
  String get gameJigsaw => 'Termine l\'image !';

  @override
  String get gameSnowman => 'Fais un bonhomme de neige !';

  @override
  String get gameDressBear => 'Habille l\'ourson !';

  @override
  String get gamePizza => 'Ajoute la garniture !';

  @override
  String get gameCake => 'Ajoute les bougies !';

  @override
  String get gameGarden => 'Plante les graines !';

  @override
  String get gameMemory => 'Trouve les paires !';

  @override
  String progPopped(int count) {
    return '$count éclatées';
  }

  @override
  String progHellos(int count) {
    return '$count coucous';
  }

  @override
  String progFireworks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count feux d\'artifice',
      one: '1 feu d\'artifice',
    );
    return '$_temp0';
  }

  @override
  String progApples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pommes',
      one: '1 pomme',
    );
    return '$_temp0';
  }

  @override
  String progSnowflakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count flocons',
      one: '1 flocon',
    );
    return '$_temp0';
  }

  @override
  String progPopcorn(int count) {
    return '$count pop-corn';
  }

  @override
  String progLeaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count feuilles',
      one: '1 feuille',
    );
    return '$_temp0';
  }

  @override
  String progKites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cerfs-volants',
      one: '1 cerf-volant',
    );
    return '$_temp0';
  }

  @override
  String progHops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sauts',
      one: '1 saut',
    );
    return '$_temp0';
  }

  @override
  String progQuacks(int count) {
    return '$count coin-coin';
  }

  @override
  String progSorted(int count) {
    return '$count triés';
  }

  @override
  String progSnacks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count goûters',
      one: '1 goûter',
    );
    return '$_temp0';
  }

  @override
  String progParked(int count) {
    return '$count garées';
  }

  @override
  String progLetters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lettres',
      one: '1 lettre',
    );
    return '$_temp0';
  }

  @override
  String progMatched(int count) {
    return '$count trouvées';
  }

  @override
  String progPuzzles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puzzles',
      one: '1 puzzle',
    );
    return '$_temp0';
  }

  @override
  String progSnowmen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bonshommes',
      one: '1 bonhomme',
    );
    return '$_temp0';
  }

  @override
  String progOutfits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tenues',
      one: '1 tenue',
    );
    return '$_temp0';
  }

  @override
  String progPizzas(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pizzas',
      one: '1 pizza',
    );
    return '$_temp0';
  }

  @override
  String progCakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gâteaux',
      one: '1 gâteau',
    );
    return '$_temp0';
  }

  @override
  String progRight(int count) {
    return '$count bonnes réponses';
  }

  @override
  String quizFindShape(String shape) {
    String _temp0 = intl.Intl.selectLogic(shape, {
      'circle': 'Trouve le cercle !',
      'square': 'Trouve le carré !',
      'triangle': 'Trouve le triangle !',
      'star': 'Trouve l\'étoile !',
      'heart': 'Trouve le cœur !',
      'rectangle': 'Trouve le rectangle !',
      'oval': 'Trouve l\'ovale !',
      'other': 'Trouve le losange !',
    });
    return '$_temp0';
  }

  @override
  String quizFindColor(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'red': 'Lequel est rouge ?',
      'yellow': 'Lequel est jaune ?',
      'blue': 'Lequel est bleu ?',
      'green': 'Lequel est vert ?',
      'orange': 'Lequel est orange ?',
      'purple': 'Lequel est violet ?',
      'pink': 'Lequel est rose ?',
      'other': 'Lequel est marron ?',
    });
    return '$_temp0';
  }

  @override
  String quizFindAnimal(String animal) {
    String _temp0 = intl.Intl.selectLogic(animal, {
      'cat': 'Où est le chat ?',
      'dog': 'Où est le chien ?',
      'bunny': 'Où est le lapin ?',
      'duck': 'Où est le canard ?',
      'pig': 'Où est le cochon ?',
      'cow': 'Où est la vache ?',
      'sheep': 'Où est le mouton ?',
      'fish': 'Où est le poisson ?',
      'bee': 'Où est l\'abeille ?',
      'penguin': 'Où est le pingouin ?',
      'frog': 'Où est la grenouille ?',
      'turtle': 'Où est la tortue ?',
      'owl': 'Où est le hibou ?',
      'other': 'Où est la coccinelle ?',
    });
    return '$_temp0';
  }

  @override
  String quizFindFruit(String fruit) {
    String _temp0 = intl.Intl.selectLogic(fruit, {
      'apple': 'Trouve la pomme !',
      'banana': 'Trouve la banane !',
      'orange': 'Trouve l\'orange !',
      'grapes': 'Trouve le raisin !',
      'strawberry': 'Trouve la fraise !',
      'watermelon': 'Trouve la pastèque !',
      'pear': 'Trouve la poire !',
      'other': 'Trouve les cerises !',
    });
    return '$_temp0';
  }

  @override
  String quizFeeling(String feeling) {
    String _temp0 = intl.Intl.selectLogic(feeling, {
      'happy': 'Qui est content ?',
      'sad': 'Qui est triste ?',
      'surprised': 'Qui est surpris ?',
      'sleepy': 'Qui a sommeil ?',
      'other': 'Qui fait le clown ?',
    });
    return '$_temp0';
  }

  @override
  String quizFindLetter(String letter) {
    return 'Trouve la lettre $letter !';
  }

  @override
  String quizFindNumber(int number) {
    return 'Trouve le nombre $number !';
  }

  @override
  String get quizHowMany => 'Combien y en a-t-il ?';

  @override
  String get quizBiggest => 'Touche le plus grand !';

  @override
  String get quizSmallest => 'Touche le plus petit !';

  @override
  String get quizOddOne => 'Lequel est différent ?';

  @override
  String get quizWhichShadow => 'Quelle est son ombre ?';

  @override
  String get quizMix => 'Quelle couleur ça fait ?';

  @override
  String get quizMore => 'Quelle assiette en a le plus ?';

  @override
  String get quizFewer => 'Quelle assiette en a le moins ?';

  @override
  String get quizWhatNext => 'Qu\'est-ce qui vient après ?';

  @override
  String get gameBubbleBathName => 'Bulles de bain';

  @override
  String get gameBubbleBathGoal => 'Éclate les bulles du bain !';

  @override
  String get gameBubbleBathHowTo =>
      'Touche les bulles qui montent. Trouve celle du canard !';

  @override
  String get gamePeekabooName => 'Coucou les lapins';

  @override
  String get gamePeekabooGoal => 'Dis bonjour aux lapins !';

  @override
  String get gamePeekabooHowTo =>
      'Touche un lapin quand il sort de son terrier.';

  @override
  String get gameFireworksName => 'Nuit des feux d\'artifice';

  @override
  String get gameFireworksGoal => 'Illumine le ciel de la nuit !';

  @override
  String get gameFireworksHowTo =>
      'Touche les fusées pour faire des feux d\'artifice.';

  @override
  String get gameOrchardName => 'Cueillette de pommes';

  @override
  String get gameOrchardGoal => 'Remplis le panier de pommes !';

  @override
  String get gameOrchardHowTo =>
      'Touche les pommes de l\'arbre pour les cueillir.';

  @override
  String get gameSnowflakeName => 'Danse des flocons';

  @override
  String get gameSnowflakeGoal => 'Attrape les flocons qui dansent !';

  @override
  String get gameSnowflakeHowTo =>
      'Touche les flocons avant qu\'ils touchent la neige.';

  @override
  String get gamePopcornName => 'Fête du pop-corn';

  @override
  String get gamePopcornGoal => 'Attrape le pop-corn qui saute !';

  @override
  String get gamePopcornHowTo =>
      'Touche le pop-corn quand il saute de la casserole.';

  @override
  String get gameLeavesName => 'Feuilles qui tombent';

  @override
  String get gameLeavesGoal => 'Attrape les feuilles d\'automne !';

  @override
  String get gameLeavesHowTo => 'Touche les feuilles qui tombent de l\'arbre.';

  @override
  String get gameKitesName => 'Fête des cerfs-volants';

  @override
  String get gameKitesGoal => 'Fais danser les cerfs-volants !';

  @override
  String get gameKitesHowTo => 'Touche les cerfs-volants portés par le vent.';

  @override
  String get gameSheepName => 'Saute-mouton';

  @override
  String get gameSheepGoal => 'Aide les moutons à sauter !';

  @override
  String get gameSheepHowTo =>
      'Touche un mouton près de la barrière pour le faire sauter.';

  @override
  String get gameDucksName => 'Rivière des canards';

  @override
  String get gameDucksGoal => 'Dis bonjour aux canards !';

  @override
  String get gameDucksHowTo =>
      'Touche les canards qui flottent sur la rivière.';

  @override
  String get gameCrayonCupsName => 'Pots de couleurs';

  @override
  String get gameCrayonCupsGoal => 'Range les couleurs dans les pots !';

  @override
  String get gameCrayonCupsHowTo =>
      'Glisse chaque objet dans le pot de la même couleur.';

  @override
  String get gameRecycleName => 'Petit recycleur';

  @override
  String get gameRecycleGoal => 'Aide à trier les déchets !';

  @override
  String get gameRecycleHowTo =>
      'Glisse papier, plastique et verre dans le bac avec le même dessin.';

  @override
  String get gameSnacksName => 'L\'heure du goûter';

  @override
  String get gameSnacksGoal => 'Donne à chaque animal son goûter !';

  @override
  String get gameSnacksHowTo =>
      'Glisse chaque goûter vers l\'animal qui l\'aime.';

  @override
  String get gameSeasonsName => 'Été ou hiver';

  @override
  String get gameSeasonsGoal => 'Range les choses du chaud et du froid !';

  @override
  String get gameSeasonsHowTo =>
      'Glisse chaque objet du côté du soleil ou de la neige.';

  @override
  String get gameDayNightName => 'Jour ou nuit';

  @override
  String get gameDayNightGoal => 'Qu\'est-ce qui va le jour ou la nuit ?';

  @override
  String get gameDayNightHowTo =>
      'Glisse chaque image vers le ciel de jour ou de nuit.';

  @override
  String get gameGarageName => 'Gare les voitures';

  @override
  String get gameGarageGoal => 'Gare chaque voiture chez elle !';

  @override
  String get gameGarageHowTo =>
      'Glisse chaque voiture dans le garage de la même couleur.';

  @override
  String get gameMailName => 'Petit facteur';

  @override
  String get gameMailGoal => 'Distribue les lettres selon la forme !';

  @override
  String get gameMailHowTo =>
      'Glisse chaque lettre dans la boîte avec la même forme que son timbre.';

  @override
  String get gameBigSmallName => 'Grand ou petit';

  @override
  String get gameBigSmallGoal => 'Range les grands et les petits !';

  @override
  String get gameBigSmallHowTo =>
      'Glisse les grands objets dans la grande boîte, les petits dans la petite.';

  @override
  String get gameShadowName => 'Les ombres';

  @override
  String get gameShadowGoal => 'Associe chaque image à son ombre !';

  @override
  String get gameShadowHowTo =>
      'Glisse chaque image sur l\'ombre de la même forme.';

  @override
  String get gameJigsawName => 'Petit puzzle';

  @override
  String get gameJigsawGoal => 'Reconstitue l\'image !';

  @override
  String get gameJigsawHowTo => 'Glisse chaque pièce à sa place dans le cadre.';

  @override
  String get gameSnowmanName => 'Bonhomme de neige';

  @override
  String get gameSnowmanGoal => 'Fais un joyeux bonhomme de neige !';

  @override
  String get gameSnowmanHowTo =>
      'Glisse les boules, le chapeau et l\'écharpe à leur place.';

  @override
  String get gameDressBearName => 'Habille l\'ourson';

  @override
  String get gameDressBearGoal => 'Prépare l\'ourson pour la balade !';

  @override
  String get gameDressBearHowTo =>
      'Glisse le bonnet, les lunettes, l\'écharpe et les bottes sur l\'ourson.';

  @override
  String get gamePizzaName => 'Chef pizzaïolo';

  @override
  String get gamePizzaGoal => 'Prépare une bonne pizza !';

  @override
  String get gamePizzaHowTo =>
      'Glisse la garniture sur la pizza pour remplir chaque place.';

  @override
  String get gameCakeName => 'Gâteau d\'anniversaire';

  @override
  String get gameCakeGoal => 'Décore le gâteau d\'anniversaire !';

  @override
  String get gameCakeHowTo =>
      'Glisse les bougies sur le gâteau pour les allumer.';

  @override
  String get gameGardenName => 'Petit jardinier';

  @override
  String get gameGardenGoal => 'Fais pousser un jardin de fleurs !';

  @override
  String get gameGardenHowTo =>
      'Glisse les graines dans les trous pour faire pousser des fleurs.';

  @override
  String get gameShapeFinderName => 'Les formes';

  @override
  String get gameShapeFinderGoal => 'Apprends les cercles, étoiles et plus !';

  @override
  String get gameShapeFinderHowTo => 'Touche la forme demandée.';

  @override
  String get gameColorFinderName => 'Les couleurs';

  @override
  String get gameColorFinderGoal => 'Apprends les couleurs !';

  @override
  String get gameColorFinderHowTo => 'Touche la tache de la couleur demandée.';

  @override
  String get gameAnimalsName => 'Les animaux';

  @override
  String get gameAnimalsGoal => 'Découvre les animaux !';

  @override
  String get gameAnimalsHowTo => 'Touche l\'animal demandé.';

  @override
  String get gameCountName => 'Compte avec moi';

  @override
  String get gameCountGoal => 'Compte de 1 à 9 !';

  @override
  String get gameCountHowTo => 'Compte les fruits, puis touche le bon nombre.';

  @override
  String get gameSizesName => 'Le plus grand, le plus petit';

  @override
  String get gameSizesGoal => 'Repère le grand et le petit !';

  @override
  String get gameSizesHowTo =>
      'Touche le plus grand ou le plus petit, comme demandé.';

  @override
  String get gameOddOneName => 'L\'intrus';

  @override
  String get gameOddOneGoal => 'Trouve l\'intrus !';

  @override
  String get gameOddOneHowTo =>
      'Regarde les cartes et touche celle qui n\'est pas pareille.';

  @override
  String get gameMemoryName => 'Memory';

  @override
  String get gameMemoryGoal => 'Trouve les paires d\'animaux !';

  @override
  String get gameMemoryHowTo =>
      'Touche deux cartes pour les retourner. Trouve toutes les paires !';

  @override
  String get gameLettersName => 'Chasse aux lettres';

  @override
  String get gameLettersGoal => 'Apprends l\'alphabet !';

  @override
  String get gameLettersHowTo =>
      'Trouve le cube avec la même lettre que la grande.';

  @override
  String get gameNumbersName => 'Chasse aux nombres';

  @override
  String get gameNumbersGoal => 'Apprends les nombres !';

  @override
  String get gameNumbersHowTo =>
      'Compte les points et touche le cube avec ce nombre.';

  @override
  String get gameWhoseShadowName => 'À qui est l\'ombre ?';

  @override
  String get gameWhoseShadowGoal => 'Quelle ombre est à qui ?';

  @override
  String get gameWhoseShadowHowTo => 'Regarde l\'animal et touche son ombre.';

  @override
  String get gameColorMixName => 'Mélange de couleurs';

  @override
  String get gameColorMixGoal => 'Découvre les mélanges !';

  @override
  String get gameColorMixHowTo =>
      'Deux peintures se mélangent. Touche la couleur obtenue.';

  @override
  String get gameFeelingsName => 'Les émotions';

  @override
  String get gameFeelingsGoal => 'Apprends content, triste et plus !';

  @override
  String get gameFeelingsHowTo =>
      'Touche le visage qui montre l\'émotion demandée.';

  @override
  String get gameMoreLessName => 'Plus ou moins';

  @override
  String get gameMoreLessGoal => 'Où y en a-t-il plus ? Moins ?';

  @override
  String get gameMoreLessHowTo =>
      'Regarde les deux assiettes et touche celle demandée.';

  @override
  String get gameFruitsName => 'Les fruits';

  @override
  String get gameFruitsGoal => 'Apprends le nom des fruits !';

  @override
  String get gameFruitsHowTo => 'Touche le fruit demandé.';

  @override
  String get gameWhatNextName => 'Et après ?';

  @override
  String get gameWhatNextGoal => 'Termine la suite !';

  @override
  String get gameWhatNextHowTo =>
      'Regarde la suite et touche la forme qui vient après.';

  @override
  String get dailyLimitTitle => 'C\'est fini pour aujourd\'hui !';

  @override
  String dailyLimitBody(int count) {
    return 'Tu as joué à ce jeu $count fois aujourd\'hui. Reviens demain pour rejouer !';
  }

  @override
  String get premiumUnlimited => 'Premium : joue autant que tu veux !';

  @override
  String get playCountsAfterMinute =>
      'Une partie compte après 1 minute de jeu.';
}
