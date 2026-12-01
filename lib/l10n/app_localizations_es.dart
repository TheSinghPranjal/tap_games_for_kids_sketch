// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Tap & Drag Games : Kids';

  @override
  String get homeTitleLine1 => 'Toca y Arrastra';

  @override
  String get homeTitleLine2 => 'Juegos';

  @override
  String get homeTitleSemantics => 'Juegos de tocar y arrastrar';

  @override
  String get homePlayGames => '¡A\njugar!';

  @override
  String get homeRewards => 'Premios';

  @override
  String get rewardsTitle => 'Mis premios';

  @override
  String get rewardsGemsSaved => 'gemas guardadas';

  @override
  String rewardsStarsToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count estrellas hoy',
      one: '1 estrella hoy',
    );
    return '$_temp0';
  }

  @override
  String rewardsStarsPerGem(int points) {
    return 'Cada $points estrellas = 1 gema';
  }

  @override
  String rewardsFreePlaysPerDay(int count) {
    return '$count partidas gratis por juego cada día';
  }

  @override
  String get rewardsYay => '¡Bien!';

  @override
  String get hubTitle => 'Toca y Arrastra';

  @override
  String get hubSubtitle => '¡Elige un juego y juega!';

  @override
  String get filterTap => 'Tocar';

  @override
  String get filterDrag => 'Arrastrar';

  @override
  String get filterFavorites => 'Favoritos';

  @override
  String get interactionTap => 'Tocar';

  @override
  String get interactionDrag => 'Arrastrar';

  @override
  String get interactionTapDrag => 'Tocar + Arrastrar';

  @override
  String get favoriteAdd => 'Añadir a favoritos';

  @override
  String get favoriteRemove => 'Quitar de favoritos';

  @override
  String freePlaysLeftToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count partidas gratis hoy',
      one: 'Queda 1 partida gratis hoy',
    );
    return '$_temp0';
  }

  @override
  String get play => 'Jugar';

  @override
  String get resting => 'Descansa';

  @override
  String get favoritesEmpty =>
      '¡Toca un corazón para guardar aquí tus juegos favoritos!';

  @override
  String get back => 'Atrás';

  @override
  String get settings => 'Ajustes';

  @override
  String gemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gemas',
      one: '1 gema',
    );
    return '$_temp0';
  }

  @override
  String get restingTitle => 'Este juego está descansando';

  @override
  String get restingBody => '¡Prueba otro juego por ahora!';

  @override
  String get oops => '¡Uy!';

  @override
  String get startFailedBody => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get backToGames => 'Volver a los juegos';

  @override
  String get ok => 'Vale';

  @override
  String get freePlaysToday => 'Partidas gratis hoy';

  @override
  String freePlaysRemaining(int remaining, int total) {
    return 'Quedan $remaining de $total';
  }

  @override
  String get comeBackTomorrow => '¡Vuelve mañana para más partidas gratis!';

  @override
  String get gameRestingNow => 'Este juego está descansando ahora';

  @override
  String get start => 'Empezar';

  @override
  String get pause => 'Pausa';

  @override
  String get paused => 'En pausa';

  @override
  String get keepPlaying => 'Seguir jugando';

  @override
  String get soundOn => 'Sonido sí';

  @override
  String get soundOff => 'Sonido no';

  @override
  String get games => 'Juegos';

  @override
  String get progressSaved => 'Tus estrellas y gemas están guardadas.';

  @override
  String get cheerAmazing => '¡Increíble!';

  @override
  String get cheerGreat => '¡Muy bien!';

  @override
  String get cheerNice => '¡Bien jugado!';

  @override
  String scoreToEarnGem(int points) {
    return '¡Consigue $points para ganar una gema!';
  }

  @override
  String youEarnedGems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¡Ganaste $count gemas!',
      one: '¡Ganaste 1 gema!',
    );
    return '$_temp0';
  }

  @override
  String get myGems => 'Mis gemas';

  @override
  String get again => 'Otra vez';

  @override
  String get freePlaysDone => 'Se acabaron las partidas gratis de hoy.';

  @override
  String get creditBy => 'por';

  @override
  String get settingsSoundSection => 'Sonido y tacto';

  @override
  String get settingsSoundEffects => 'Efectos de sonido';

  @override
  String get settingsMusic => 'Música';

  @override
  String get settingsVibration => 'Vibración';

  @override
  String get settingsLookSection => 'Apariencia';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeSystem => 'Auto';

  @override
  String get settingsGentleMotion => 'Movimiento suave';

  @override
  String get settingsGentleMotionHint => 'menos animaciones saltarinas';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsPlaySection => 'Juego';

  @override
  String get settingsLittleKid => 'Modo peques';

  @override
  String get settingsLittleKidHint =>
      'más lento, más grande, rondas más largas';

  @override
  String get settingsHowToPlay => 'Cómo jugar';

  @override
  String get settingsHowToPlayHint => 'una guía rápida con dibujos';

  @override
  String get done => 'Listo';

  @override
  String get htpPickTitle => 'Elige un juego';

  @override
  String get htpPickBody => 'Toca la tarjeta de un juego y pulsa Empezar.';

  @override
  String get htpTapTitle => 'Juegos de tocar';

  @override
  String get htpTapBody =>
      '¡Toca las cosas que se mueven lo más rápido que puedas!';

  @override
  String get htpDragTitle => 'Juegos de arrastrar';

  @override
  String get htpDragBody =>
      'Mantén algo pulsado, desliza el dedo y suéltalo en el sitio correcto.';

  @override
  String get htpStarsTitle => 'Estrellas y gemas';

  @override
  String htpStarsBody(int points) {
    return 'Cada buen movimiento te da estrellas. ¡Cada $points estrellas se convierten en 1 gema!';
  }

  @override
  String get htpFreeTitle => 'Partidas gratis';

  @override
  String htpFreeBody(int count) {
    return 'Cada juego se puede jugar $count veces al día. Una partida cuenta cuando juegas 1 minuto. ¡Vuelve mañana para jugar más!';
  }

  @override
  String get htpFavTitle => 'Guarda favoritos';

  @override
  String get htpFavBody =>
      'Toca el corazón de un juego para encontrarlo rápido en Favoritos.';

  @override
  String get htpNext => 'Siguiente';

  @override
  String get htpLetsPlay => '¡A jugar!';

  @override
  String htpStep(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get close => 'Cerrar';

  @override
  String get gameNotInHere => '¡Aquí no!';

  @override
  String get gameWrongShape => '¡Forma equivocada!';

  @override
  String get gameTryAgain => '¡Otra vez!';

  @override
  String get gameNotHere => '¡Aquí no!';

  @override
  String get gameNotThisOne => '¡Ese no!';

  @override
  String get gameSoClose => '¡Casi!';

  @override
  String get gamePerfect => '¡Perfecto!';

  @override
  String get gameOtherBucket => '¡El otro cubo!';

  @override
  String get gameShoot => '¡Tira!';

  @override
  String get gameTidyUp => '¡A ordenar!';

  @override
  String get gameToys => 'Juguetes';

  @override
  String get gameBooks => 'Libros';

  @override
  String get gameClothes => 'Ropa';

  @override
  String gameOnlyLabel(String bin) {
    String _temp0 = intl.Intl.selectLogic(bin, {
      'toys': '¡Solo juguetes!',
      'books': '¡Solo libros!',
      'other': '¡Solo ropa!',
    });
    return '$_temp0';
  }

  @override
  String get gameToyBox => 'JUGUETES';

  @override
  String get gameApples => 'Manzanas';

  @override
  String get gameBananas => 'Plátanos';

  @override
  String get gameOranges => 'Naranjas';

  @override
  String gameCrateFor(String fruit) {
    String _temp0 = intl.Intl.selectLogic(fruit, {
      'apples': '¡Esa caja es de manzanas!',
      'bananas': '¡Esa caja es de plátanos!',
      'other': '¡Esa caja es de naranjas!',
    });
    return '$_temp0';
  }

  @override
  String get gameOrder => 'Pedido';

  @override
  String get gameFind => 'Busca';

  @override
  String get gameMatchShapes => '¡Une las formas!';

  @override
  String get gameMatchSocks => '¡Junta los calcetines!';

  @override
  String get gameFindTwin => '¡Busca su pareja!';

  @override
  String get gameWatchBall => '¡Mira la pelota!';

  @override
  String get gameKeepWatching => 'Sigue mirando...';

  @override
  String get gameWhereBall => '¿Dónde está la pelota?';

  @override
  String get gameFoundIt => '¡La encontraste!';

  @override
  String get gameItWasHere => '¡Estaba aquí!';

  @override
  String get gameGreatPattern => '¡Muy bien!';

  @override
  String get gameWhatNext => '¿Qué sigue?';

  @override
  String progClean(int percent) {
    return '$percent% limpio';
  }

  @override
  String progBalloons(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count globos',
      one: '1 globo',
    );
    return '$_temp0';
  }

  @override
  String progBalls(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pelotas',
      one: '1 pelota',
    );
    return '$_temp0';
  }

  @override
  String progTreasures(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tesoros',
      one: '1 tesoro',
    );
    return '$_temp0';
  }

  @override
  String progBaskets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count canastas',
      one: '1 canasta',
    );
    return '$_temp0';
  }

  @override
  String progBlooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count flores',
      one: '1 flor',
    );
    return '$_temp0';
  }

  @override
  String progButterflies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mariposas',
      one: '1 mariposa',
    );
    return '$_temp0';
  }

  @override
  String progFireflies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count luciérnagas',
      one: '1 luciérnaga',
    );
    return '$_temp0';
  }

  @override
  String progFound(int count) {
    return '$count encontradas';
  }

  @override
  String progMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comidas',
      one: '1 comida',
    );
    return '$_temp0';
  }

  @override
  String progChicks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pollitos',
      one: '1 pollito',
    );
    return '$_temp0';
  }

  @override
  String progFlowers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count flores',
      one: '1 flor',
    );
    return '$_temp0';
  }

  @override
  String progOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pedidos',
      one: '1 pedido',
    );
    return '$_temp0';
  }

  @override
  String progScoops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bolas',
      one: '1 bola',
    );
    return '$_temp0';
  }

  @override
  String progGemsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gemas',
      one: '1 gema',
    );
    return '$_temp0';
  }

  @override
  String progPatterns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series',
      one: '1 serie',
    );
    return '$_temp0';
  }

  @override
  String progSaved(int count) {
    return '$count a salvo';
  }

  @override
  String progLadybugs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mariquitas',
      one: '1 mariquita',
    );
    return '$_temp0';
  }

  @override
  String progCrossed(int count) {
    return '$count cruces';
  }

  @override
  String progPearls(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perlas',
      one: '1 perla',
    );
    return '$_temp0';
  }

  @override
  String progYummyFish(int count) {
    return '$count peces ricos';
  }

  @override
  String progFish(int count) {
    return '$count peces';
  }

  @override
  String progShooed(int count) {
    return '$count espantados';
  }

  @override
  String progDrops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gotas',
      one: '1 gota',
    );
    return '$_temp0';
  }

  @override
  String progLanded(int count) {
    return '$count aterrizajes';
  }

  @override
  String progShapes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count formas',
      one: '1 forma',
    );
    return '$_temp0';
  }

  @override
  String progPairs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pares',
      one: '1 par',
    );
    return '$_temp0';
  }

  @override
  String progTidied(int count) {
    return '$count ordenados';
  }

  @override
  String progTurtles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tortugas a salvo',
      one: '1 tortuga a salvo',
    );
    return '$_temp0';
  }

  @override
  String progStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count estrellas',
      one: '1 estrella',
    );
    return '$_temp0';
  }

  @override
  String progWakeUps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count despertares',
      one: '1 despertar',
    );
    return '$_temp0';
  }

  @override
  String progWatered(int count) {
    return '$count regadas';
  }

  @override
  String get gamePondFishName => 'Pesca en el estanque';

  @override
  String get gamePondFishGoal => '¡Toca los peces para atraparlos!';

  @override
  String get gamePondFishHowTo =>
      'Toca un pez que nada para meterlo en la cesta.';

  @override
  String get gameFlowerBasketName => 'Cesta de flores';

  @override
  String get gameFlowerBasketGoal => '¡Recoge las flores cuando se abran!';

  @override
  String get gameFlowerBasketHowTo =>
      'Espera a que se abra un capullo y toca la flor.';

  @override
  String get gameStarCollectorName => 'Cazaestrellas';

  @override
  String get gameStarCollectorGoal => '¡Junta estrellas brillantes!';

  @override
  String get gameStarCollectorHowTo =>
      'Toca las estrellas. ¡Las grandes doradas son muy especiales!';

  @override
  String get gamePenguinFeastName => 'Festín del pingüino';

  @override
  String get gamePenguinFeastGoal => '¡Alimenta al pingüino bebé hambriento!';

  @override
  String get gamePenguinFeastHowTo =>
      'Toca un pez que salta para enviárselo al pingüino.';

  @override
  String get gameFireflyName => 'Atrapa luciérnagas';

  @override
  String get gameFireflyGoal => '¡Ilumina el jardín de noche!';

  @override
  String get gameFireflyHowTo =>
      'Toca las luciérnagas brillantes antes de que se vayan volando.';

  @override
  String get gameBeachTreasuresName => 'Tesoros de la playa';

  @override
  String get gameBeachTreasuresGoal => '¡Encuentra conchas y estrellas de mar!';

  @override
  String get gameBeachTreasuresHowTo =>
      'Toca los tesoros en la arena. ¡Las conchas doradas son muy especiales!';

  @override
  String get gameRaindropName => 'Gotas de arcoíris';

  @override
  String get gameRaindropGoal => '¡Llena el frasco para un amigo con sed!';

  @override
  String get gameRaindropHowTo =>
      'Toca las gotas que caen para llenar el frasco.';

  @override
  String get gameRocketLaunchName => 'Lanza el cohete';

  @override
  String get gameRocketLaunchGoal => '¡Aterriza cohetes en el planeta!';

  @override
  String get gameRocketLaunchHowTo =>
      'Cuando la flecha apunte al planeta, ¡toca para lanzar!';

  @override
  String get gameBalloonParadeName => 'Desfile de globos';

  @override
  String get gameBalloonParadeGoal => '¡Revienta los globos que flotan!';

  @override
  String get gameBalloonParadeHowTo =>
      'Toca los globos antes de que se vayan flotando.';

  @override
  String get gameBusyBeeName => 'Jardín de abejas';

  @override
  String get gameBusyBeeGoal => '¡Ayuda a las abejas a abrir flores!';

  @override
  String get gameBusyBeeHowTo =>
      'Toca una abeja cuando visite un capullo para que la flor se abra.';

  @override
  String get gameHatchChickName => '¡Sal, pollito!';

  @override
  String get gameHatchChickGoal => '¡Ayuda a los pollitos a nacer!';

  @override
  String get gameHatchChickHowTo =>
      'Toca varias veces el huevo que se mueve para que salga el pollito.';

  @override
  String get gameLadybugName => 'Mariquitas en la hoja';

  @override
  String get gameLadybugGoal => '¡Ayuda a las mariquitas a volar!';

  @override
  String get gameLadybugHowTo =>
      'Toca una mariquita que camina para que vuele. ¡Las doradas son muy especiales!';

  @override
  String get gameBasketballName => 'Reto de canastas';

  @override
  String get gameBasketballGoal => '¡Encesta con la flecha!';

  @override
  String get gameBasketballHowTo =>
      'Cuando la flecha apunte a una canasta, ¡toca Tira!';

  @override
  String get gameGemMineName => 'Encuentra la gema';

  @override
  String get gameGemMineGoal => '¡Rompe cajas para encontrar la gema!';

  @override
  String get gameGemMineHowTo =>
      'Toca las cajas con el martillo. ¡La caja igual al cartel tiene la gema!';

  @override
  String get gameCupShuffleName => 'Los vasos mágicos';

  @override
  String get gameCupShuffleGoal => '¡Encuentra la pelota bajo el vaso!';

  @override
  String get gameCupShuffleHowTo =>
      'Mira la pelota, sigue su vaso y toca donde se esconde.';

  @override
  String get gamePatternEggsName => 'Huevos en serie';

  @override
  String get gamePatternEggsGoal => '¡Encuentra el huevo que sigue!';

  @override
  String get gamePatternEggsHowTo =>
      'Mira la serie de huevos y toca el huevo que va después.';

  @override
  String get gameCleanRoomName => 'Ordena mi cuarto';

  @override
  String get gameCleanRoomGoal => '¡Guarda juguetes, libros y ropa!';

  @override
  String get gameCleanRoomHowTo =>
      'Toca algo desordenado para guardarlo, o cambia a Arrastrar y llévalo a su sitio.';

  @override
  String get gameButterflyName => 'Atrapa mariposas';

  @override
  String get gameButterflyGoal => '¡Lleva las mariposas a su jardín!';

  @override
  String get gameButterflyHowTo =>
      'Toca una mariposa que revolotea para enviarla al jardín.';

  @override
  String get gameWakeOwlsName => '¡Despierten, buhitos!';

  @override
  String get gameWakeOwlsGoal => '¡Despierta a los búhos dormilones!';

  @override
  String get gameWakeOwlsHowTo =>
      'Toca un búho dormido para despertarlo y verlo volar.';

  @override
  String get gameTurtleRescueName => 'Rescate de tortuguitas';

  @override
  String get gameTurtleRescueGoal =>
      '¡Ayuda a las tortuguitas a llegar al arrecife!';

  @override
  String get gameTurtleRescueHowTo =>
      'Toca una tortuguita y nadará a casa, al arrecife de coral.';

  @override
  String get gamePearlDiverName => 'Buceo de perlas';

  @override
  String get gamePearlDiverGoal => '¡Recoge perlas de las conchas!';

  @override
  String get gamePearlDiverHowTo =>
      'Cuando una concha se abra y muestre su perla, ¡tócala!';

  @override
  String get gameIceCreamName => 'Atrapa helados';

  @override
  String get gameIceCreamGoal => '¡Atrapa las bolas que caen!';

  @override
  String get gameIceCreamHowTo =>
      'Arrastra el cucurucho a izquierda y derecha para atrapar cada bola.';

  @override
  String get gameJellyfishName => 'Medusas brillantes';

  @override
  String get gameJellyfishGoal => '¡Salva al buceador bebé de las medusas!';

  @override
  String get gameJellyfishHowTo =>
      'Arrastra cada medusa brillante fuera de la pantalla para iluminar el mar.';

  @override
  String get gameBouncyBallsName => 'Pelotas saltarinas';

  @override
  String get gameBouncyBallsGoal => '¡Lleva cada pelota a su cubo!';

  @override
  String get gameBouncyBallsHowTo =>
      'Agarra una pelota que bota y suéltala en el cubo del mismo color.';

  @override
  String get gameFruitMarketName => 'Mercado de frutas';

  @override
  String get gameFruitMarketGoal => '¡Pon la fruta en la caja correcta!';

  @override
  String get gameFruitMarketHowTo =>
      'Arrastra cada fruta a su caja para completar el pedido.';

  @override
  String get gameTidyUpName => 'Hora de ordenar';

  @override
  String get gameTidyUpGoal => '¡Guarda juguetes, libros y ropa!';

  @override
  String get gameTidyUpHowTo => 'Arrastra cada cosa al sitio con su etiqueta.';

  @override
  String get gameShapeBoxName => 'Caja de formas';

  @override
  String get gameShapeBoxGoal => '¡Mete cada forma en su hueco!';

  @override
  String get gameShapeBoxHowTo =>
      'Arrastra círculos, cuadrados y triángulos a los huecos iguales.';

  @override
  String get gameSockPairsName => 'Parejas de calcetines';

  @override
  String get gameSockPairsGoal => '¡Encuentra la pareja de cada calcetín!';

  @override
  String get gameSockPairsHowTo =>
      'Arrastra cada calcetín al cajón con el calcetín igual.';

  @override
  String get gameWaterPlantsName => 'Riega las plantas';

  @override
  String get gameWaterPlantsGoal =>
      '¡Riega las plantas con sed para que florezcan!';

  @override
  String get gameWaterPlantsHowTo =>
      'Arrastra la regadera sobre una planta con sed y mantenla ahí.';

  @override
  String get gameFeedPenguinName => 'Dale de comer al pingüino';

  @override
  String get gameFeedPenguinGoal =>
      '¡Dale al pingüino todos los peces que quiera!';

  @override
  String get gameFeedPenguinHowTo =>
      'Arrastra peces del cubo al pingüino hambriento.';

  @override
  String get gamePondPathName => 'Camino del estanque';

  @override
  String get gamePondPathGoal => '¡Haz un camino de piedras para la rana!';

  @override
  String get gamePondPathHowTo =>
      'Arrastra cada piedra al hueco con la misma forma.';

  @override
  String get gameSleepingMonsterName => 'No despiertes al monstruo';

  @override
  String get gameSleepingMonsterGoal =>
      '¡Espanta a los bebés antes de que despierten a papá!';

  @override
  String get gameSleepingMonsterHowTo =>
      'Arrastra o desliza a los monstruitos fuera de la pantalla antes de que toquen al monstruo dormido.';

  @override
  String get filterOthers => 'Otros';

  @override
  String get moreGamesSoon => '¡Pronto habrá más juegos!';

  @override
  String get gameTryAnother => '¡Prueba otro sitio!';

  @override
  String get gameWrongColor => '¡Busca el mismo color!';

  @override
  String get gameColorMatch => '¡Colores iguales!';

  @override
  String get gameRecycle => '¡A reciclar!';

  @override
  String get gameNotHungry => '¡Eso no es lo mío!';

  @override
  String get gameSnackTime => '¡Hora de comer!';

  @override
  String get gameTooWarm => '¡Hace calor para eso!';

  @override
  String get gameTooCold => '¡Hace frío para eso!';

  @override
  String get gameSummerWinter => '¿Verano o invierno?';

  @override
  String get gameSummer => 'Verano';

  @override
  String get gameWinter => 'Invierno';

  @override
  String get gameThatsNight => '¡Eso es de noche!';

  @override
  String get gameThatsDay => '¡Eso es de día!';

  @override
  String get gameDayNight => '¿Día o noche?';

  @override
  String get gameParkCars => '¡Aparca los coches!';

  @override
  String get gameMailTime => '¡Reparte las cartas!';

  @override
  String get gameTooSmall => '¡Ese es pequeño!';

  @override
  String get gameTooBig => '¡Ese es grande!';

  @override
  String get gameBigSmall => '¿Grande o pequeño?';

  @override
  String get gameBig => 'GRANDE';

  @override
  String get gameSmall => 'pequeño';

  @override
  String get gameFindShadow => '¡Busca las sombras!';

  @override
  String get gameJigsaw => '¡Completa el dibujo!';

  @override
  String get gameSnowman => '¡Haz un muñeco de nieve!';

  @override
  String get gameDressBear => '¡Viste al osito!';

  @override
  String get gamePizza => '¡Pon los ingredientes!';

  @override
  String get gameCake => '¡Pon las velas!';

  @override
  String get gameGarden => '¡Planta las semillas!';

  @override
  String get gameMemory => '¡Busca las parejas!';

  @override
  String progPopped(int count) {
    return '$count explotadas';
  }

  @override
  String progHellos(int count) {
    return '$count saludos';
  }

  @override
  String progFireworks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fuegos',
      one: '1 fuego',
    );
    return '$_temp0';
  }

  @override
  String progApples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count manzanas',
      one: '1 manzana',
    );
    return '$_temp0';
  }

  @override
  String progSnowflakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count copos',
      one: '1 copo',
    );
    return '$_temp0';
  }

  @override
  String progPopcorn(int count) {
    return '$count palomitas';
  }

  @override
  String progLeaves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hojas',
      one: '1 hoja',
    );
    return '$_temp0';
  }

  @override
  String progKites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cometas',
      one: '1 cometa',
    );
    return '$_temp0';
  }

  @override
  String progHops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saltos',
      one: '1 salto',
    );
    return '$_temp0';
  }

  @override
  String progQuacks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cuacs',
      one: '1 cuac',
    );
    return '$_temp0';
  }

  @override
  String progSorted(int count) {
    return '$count ordenados';
  }

  @override
  String progSnacks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bocados',
      one: '1 bocado',
    );
    return '$_temp0';
  }

  @override
  String progParked(int count) {
    return '$count aparcados';
  }

  @override
  String progLetters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartas',
      one: '1 carta',
    );
    return '$_temp0';
  }

  @override
  String progMatched(int count) {
    return '$count emparejadas';
  }

  @override
  String progPuzzles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puzles',
      one: '1 puzle',
    );
    return '$_temp0';
  }

  @override
  String progSnowmen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count muñecos',
      one: '1 muñeco',
    );
    return '$_temp0';
  }

  @override
  String progOutfits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conjuntos',
      one: '1 conjunto',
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
      other: '$count pasteles',
      one: '1 pastel',
    );
    return '$_temp0';
  }

  @override
  String progRight(int count) {
    return '$count correctas';
  }

  @override
  String quizFindShape(String shape) {
    String _temp0 = intl.Intl.selectLogic(shape, {
      'circle': '¡Encuentra el círculo!',
      'square': '¡Encuentra el cuadrado!',
      'triangle': '¡Encuentra el triángulo!',
      'star': '¡Encuentra la estrella!',
      'heart': '¡Encuentra el corazón!',
      'rectangle': '¡Encuentra el rectángulo!',
      'oval': '¡Encuentra el óvalo!',
      'other': '¡Encuentra el rombo!',
    });
    return '$_temp0';
  }

  @override
  String quizFindColor(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'red': '¿Cuál es rojo?',
      'yellow': '¿Cuál es amarillo?',
      'blue': '¿Cuál es azul?',
      'green': '¿Cuál es verde?',
      'orange': '¿Cuál es naranja?',
      'purple': '¿Cuál es morado?',
      'pink': '¿Cuál es rosa?',
      'other': '¿Cuál es marrón?',
    });
    return '$_temp0';
  }

  @override
  String quizFindAnimal(String animal) {
    String _temp0 = intl.Intl.selectLogic(animal, {
      'cat': '¿Dónde está el gato?',
      'dog': '¿Dónde está el perro?',
      'bunny': '¿Dónde está el conejito?',
      'duck': '¿Dónde está el pato?',
      'pig': '¿Dónde está el cerdito?',
      'cow': '¿Dónde está la vaca?',
      'sheep': '¿Dónde está la oveja?',
      'fish': '¿Dónde está el pez?',
      'bee': '¿Dónde está la abeja?',
      'penguin': '¿Dónde está el pingüino?',
      'frog': '¿Dónde está la rana?',
      'turtle': '¿Dónde está la tortuga?',
      'owl': '¿Dónde está el búho?',
      'other': '¿Dónde está la mariquita?',
    });
    return '$_temp0';
  }

  @override
  String quizFindFruit(String fruit) {
    String _temp0 = intl.Intl.selectLogic(fruit, {
      'apple': '¡Encuentra la manzana!',
      'banana': '¡Encuentra el plátano!',
      'orange': '¡Encuentra la naranja!',
      'grapes': '¡Encuentra las uvas!',
      'strawberry': '¡Encuentra la fresa!',
      'watermelon': '¡Encuentra la sandía!',
      'pear': '¡Encuentra la pera!',
      'other': '¡Encuentra las cerezas!',
    });
    return '$_temp0';
  }

  @override
  String quizFeeling(String feeling) {
    String _temp0 = intl.Intl.selectLogic(feeling, {
      'happy': '¿Quién está feliz?',
      'sad': '¿Quién está triste?',
      'surprised': '¿Quién está sorprendido?',
      'sleepy': '¿Quién tiene sueño?',
      'other': '¿Quién está haciendo payasadas?',
    });
    return '$_temp0';
  }

  @override
  String quizFindLetter(String letter) {
    return '¡Encuentra la letra $letter!';
  }

  @override
  String quizFindNumber(int number) {
    return '¡Encuentra el número $number!';
  }

  @override
  String get quizHowMany => '¿Cuántos hay?';

  @override
  String get quizBiggest => '¡Toca el más grande!';

  @override
  String get quizSmallest => '¡Toca el más pequeño!';

  @override
  String get quizOddOne => '¿Cuál es diferente?';

  @override
  String get quizWhichShadow => '¿Cuál es su sombra?';

  @override
  String get quizMix => '¿Qué color sale?';

  @override
  String get quizMore => '¿Qué plato tiene más?';

  @override
  String get quizFewer => '¿Qué plato tiene menos?';

  @override
  String get quizWhatNext => '¿Qué sigue?';

  @override
  String get gameBubbleBathName => 'Burbujas en la bañera';

  @override
  String get gameBubbleBathGoal => '¡Explota las burbujas del baño!';

  @override
  String get gameBubbleBathHowTo =>
      'Toca las burbujas mientras suben. ¡Busca la del patito!';

  @override
  String get gamePeekabooName => 'Conejitos escondidos';

  @override
  String get gamePeekabooGoal => '¡Saluda a los conejitos!';

  @override
  String get gamePeekabooHowTo =>
      'Toca un conejito cuando asome de su madriguera.';

  @override
  String get gameFireworksName => 'Noche de fuegos';

  @override
  String get gameFireworksGoal => '¡Ilumina el cielo nocturno!';

  @override
  String get gameFireworksHowTo =>
      'Toca los cohetes para hacer fuegos artificiales.';

  @override
  String get gameOrchardName => 'Recoge manzanas';

  @override
  String get gameOrchardGoal => '¡Llena la cesta de manzanas!';

  @override
  String get gameOrchardHowTo => 'Toca las manzanas del árbol para recogerlas.';

  @override
  String get gameSnowflakeName => 'Baile de copos';

  @override
  String get gameSnowflakeGoal => '¡Atrapa los copos de nieve!';

  @override
  String get gameSnowflakeHowTo =>
      'Toca los copos antes de que lleguen al suelo.';

  @override
  String get gamePopcornName => 'Fiesta de palomitas';

  @override
  String get gamePopcornGoal => '¡Atrapa las palomitas saltarinas!';

  @override
  String get gamePopcornHowTo =>
      'Toca las palomitas mientras saltan de la olla.';

  @override
  String get gameLeavesName => 'Hojas que caen';

  @override
  String get gameLeavesGoal => '¡Atrapa las hojas de otoño!';

  @override
  String get gameLeavesHowTo => 'Toca las hojas mientras caen del árbol.';

  @override
  String get gameKitesName => 'Festival de cometas';

  @override
  String get gameKitesGoal => '¡Haz bailar las cometas!';

  @override
  String get gameKitesHowTo => 'Toca las cometas que lleva el viento.';

  @override
  String get gameSheepName => 'Ovejas saltarinas';

  @override
  String get gameSheepGoal => '¡Ayuda a las ovejas a saltar!';

  @override
  String get gameSheepHowTo => 'Toca una oveja en la valla para que salte.';

  @override
  String get gameDucksName => 'Río de patitos';

  @override
  String get gameDucksGoal => '¡Saluda a los patitos!';

  @override
  String get gameDucksHowTo => 'Toca los patitos que flotan en el río.';

  @override
  String get gameCrayonCupsName => 'Vasos de colores';

  @override
  String get gameCrayonCupsGoal => '¡Ordena los colores!';

  @override
  String get gameCrayonCupsHowTo =>
      'Arrastra cada cosa al bote del mismo color.';

  @override
  String get gameRecycleName => 'Ayudante del reciclaje';

  @override
  String get gameRecycleGoal => '¡Ayuda a reciclar!';

  @override
  String get gameRecycleHowTo =>
      'Arrastra papel, plástico y vidrio al contenedor con el mismo dibujo.';

  @override
  String get gameSnacksName => 'Hora de comer';

  @override
  String get gameSnacksGoal => '¡Dale a cada mascota su comida!';

  @override
  String get gameSnacksHowTo =>
      'Arrastra cada comida a la mascota que la quiere.';

  @override
  String get gameSeasonsName => 'Verano o invierno';

  @override
  String get gameSeasonsGoal => '¡Ordena cosas de calor y de frío!';

  @override
  String get gameSeasonsHowTo =>
      'Arrastra cada cosa al lado del sol o al de la nieve.';

  @override
  String get gameDayNightName => 'Día o noche';

  @override
  String get gameDayNightGoal => '¿Qué es de día y qué de noche?';

  @override
  String get gameDayNightHowTo =>
      'Arrastra cada dibujo al cielo de día o al de noche.';

  @override
  String get gameGarageName => 'Aparca los coches';

  @override
  String get gameGarageGoal => '¡Aparca cada coche en su casa!';

  @override
  String get gameGarageHowTo =>
      'Arrastra cada coche al garaje con la puerta del mismo color.';

  @override
  String get gameMailName => 'Pequeño cartero';

  @override
  String get gameMailGoal => '¡Reparte las cartas por formas!';

  @override
  String get gameMailHowTo =>
      'Arrastra cada carta al buzón con la misma forma que su sello.';

  @override
  String get gameBigSmallName => 'Grande o pequeño';

  @override
  String get gameBigSmallGoal => '¡Ordena lo grande y lo pequeño!';

  @override
  String get gameBigSmallHowTo =>
      'Arrastra lo grande a la caja grande y lo pequeño a la pequeña.';

  @override
  String get gameShadowName => 'Sombras iguales';

  @override
  String get gameShadowGoal => '¡Une cada dibujo con su sombra!';

  @override
  String get gameShadowHowTo =>
      'Arrastra cada dibujo a la sombra con la misma forma.';

  @override
  String get gameJigsawName => 'Puzle divertido';

  @override
  String get gameJigsawGoal => '¡Arma el dibujo otra vez!';

  @override
  String get gameJigsawHowTo => 'Arrastra cada pieza a su sitio en el marco.';

  @override
  String get gameSnowmanName => 'Muñeco de nieve';

  @override
  String get gameSnowmanGoal => '¡Haz un muñeco de nieve feliz!';

  @override
  String get gameSnowmanHowTo =>
      'Arrastra las bolas, el sombrero y la bufanda a su sitio.';

  @override
  String get gameDressBearName => 'Viste al osito';

  @override
  String get gameDressBearGoal => '¡Prepara al osito para pasear!';

  @override
  String get gameDressBearHowTo =>
      'Arrastra el gorro, las gafas, la bufanda y las botas al osito.';

  @override
  String get gamePizzaName => 'Chef de pizzas';

  @override
  String get gamePizzaGoal => '¡Haz una pizza deliciosa!';

  @override
  String get gamePizzaHowTo =>
      'Arrastra los ingredientes a la pizza hasta llenarla.';

  @override
  String get gameCakeName => 'Pastel de cumpleaños';

  @override
  String get gameCakeGoal => '¡Decora el pastel!';

  @override
  String get gameCakeHowTo => 'Arrastra las velas al pastel para encenderlas.';

  @override
  String get gameGardenName => 'Pequeño jardinero';

  @override
  String get gameGardenGoal => '¡Haz crecer un jardín de flores!';

  @override
  String get gameGardenHowTo =>
      'Arrastra las semillas a los hoyos para que crezcan flores.';

  @override
  String get gameShapeFinderName => 'Busca formas';

  @override
  String get gameShapeFinderGoal => '¡Aprende círculos, estrellas y más!';

  @override
  String get gameShapeFinderHowTo => 'Toca la forma que te piden.';

  @override
  String get gameColorFinderName => 'Busca colores';

  @override
  String get gameColorFinderGoal => '¡Aprende los colores!';

  @override
  String get gameColorFinderHowTo => 'Toca la mancha del color que te piden.';

  @override
  String get gameAnimalsName => 'Amigos animales';

  @override
  String get gameAnimalsGoal => '¡Conoce a los animales!';

  @override
  String get gameAnimalsHowTo => 'Toca el animal que te piden.';

  @override
  String get gameCountName => 'Cuenta conmigo';

  @override
  String get gameCountGoal => '¡Cuenta del 1 al 9!';

  @override
  String get gameCountHowTo => 'Cuenta la fruta y toca el número correcto.';

  @override
  String get gameSizesName => 'El más grande y el más pequeño';

  @override
  String get gameSizesGoal => '¡Distingue grande y pequeño!';

  @override
  String get gameSizesHowTo =>
      'Toca el más grande o el más pequeño, según te pidan.';

  @override
  String get gameOddOneName => 'El diferente';

  @override
  String get gameOddOneGoal => '¡Encuentra el que es distinto!';

  @override
  String get gameOddOneHowTo => 'Mira las tarjetas y toca la que no es igual.';

  @override
  String get gameMemoryName => 'Memoria';

  @override
  String get gameMemoryGoal => '¡Encuentra las parejas de animales!';

  @override
  String get gameMemoryHowTo =>
      'Toca dos cartas para darles la vuelta. ¡Encuentra todas las parejas!';

  @override
  String get gameLettersName => 'Caza de letras';

  @override
  String get gameLettersGoal => '¡Aprende el abecedario!';

  @override
  String get gameLettersHowTo =>
      'Busca el bloque con la misma letra que la grande.';

  @override
  String get gameNumbersName => 'Caza de números';

  @override
  String get gameNumbersGoal => '¡Aprende los números!';

  @override
  String get gameNumbersHowTo =>
      'Cuenta los puntos y toca el bloque con ese número.';

  @override
  String get gameWhoseShadowName => '¿De quién es la sombra?';

  @override
  String get gameWhoseShadowGoal => '¿Qué sombra es de quién?';

  @override
  String get gameWhoseShadowHowTo => 'Mira el animal y toca su sombra.';

  @override
  String get gameColorMixName => 'Mezcla colores';

  @override
  String get gameColorMixGoal => '¡Mira qué colores salen!';

  @override
  String get gameColorMixHowTo =>
      'Dos pinturas se mezclan. Toca el color que forman.';

  @override
  String get gameFeelingsName => 'Caras y emociones';

  @override
  String get gameFeelingsGoal => '¡Aprende feliz, triste y más!';

  @override
  String get gameFeelingsHowTo =>
      'Toca la cara que muestra la emoción que te piden.';

  @override
  String get gameMoreLessName => 'Más o menos';

  @override
  String get gameMoreLessGoal => '¿Dónde hay más? ¿Dónde hay menos?';

  @override
  String get gameMoreLessHowTo => 'Mira los dos platos y toca el que te piden.';

  @override
  String get gameFruitsName => 'Frutas ricas';

  @override
  String get gameFruitsGoal => '¡Aprende los nombres de las frutas!';

  @override
  String get gameFruitsHowTo => 'Toca la fruta que te piden.';

  @override
  String get gameWhatNextName => '¿Qué sigue?';

  @override
  String get gameWhatNextGoal => '¡Completa la serie!';

  @override
  String get gameWhatNextHowTo =>
      'Mira la serie y toca la forma que va después.';

  @override
  String get dailyLimitTitle => '¡Ya jugaste hoy!';

  @override
  String dailyLimitBody(int count) {
    return 'Hoy jugaste a este juego $count veces. ¡Vuelve mañana para jugar otra vez!';
  }

  @override
  String get premiumUnlimited => 'Premium: ¡juega todo lo que quieras!';

  @override
  String get playCountsAfterMinute =>
      'Una partida cuenta tras 1 minuto de juego.';
}
