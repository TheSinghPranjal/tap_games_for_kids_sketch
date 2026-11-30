// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Tap & Drag Games : Kids';

  @override
  String get homeTitleLine1 => 'टैप और ड्रैग';

  @override
  String get homeTitleLine2 => 'खेल';

  @override
  String get homeTitleSemantics => 'टैप और ड्रैग खेल';

  @override
  String get homePlayGames => 'खेल\nखेलें';

  @override
  String get homeRewards => 'इनाम';

  @override
  String get rewardsTitle => 'मेरे इनाम';

  @override
  String get rewardsGemsSaved => 'रत्न जमा हैं';

  @override
  String rewardsStarsToday(int count) {
    return 'आज $count सितारे';
  }

  @override
  String rewardsStarsPerGem(int points) {
    return 'हर $points सितारे = 1 रत्न';
  }

  @override
  String rewardsFreePlaysPerDay(int count) {
    return 'हर खेल रोज़ $count बार मुफ़्त';
  }

  @override
  String get rewardsYay => 'वाह!';

  @override
  String get hubTitle => 'टैप और ड्रैग खेल';

  @override
  String get hubSubtitle => 'कोई खेल चुनो और खेलो!';

  @override
  String get filterTap => 'टैप';

  @override
  String get filterDrag => 'ड्रैग';

  @override
  String get filterFavorites => 'पसंदीदा';

  @override
  String get interactionTap => 'टैप';

  @override
  String get interactionDrag => 'ड्रैग';

  @override
  String get interactionTapDrag => 'टैप + ड्रैग';

  @override
  String get favoriteAdd => 'पसंदीदा में जोड़ें';

  @override
  String get favoriteRemove => 'पसंदीदा से हटाएँ';

  @override
  String freePlaysLeftToday(int count) {
    return 'आज $count मुफ़्त खेल बाकी';
  }

  @override
  String get nextPlayCostsGem => 'अगला खेल 1 रत्न का है';

  @override
  String get play => 'खेलो';

  @override
  String get resting => 'आराम';

  @override
  String get favoritesEmpty => 'अपने पसंदीदा खेल यहाँ रखने के लिए दिल पर टैप करो!';

  @override
  String get back => 'वापस';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String gemsCount(int count) {
    return '$count रत्न';
  }

  @override
  String get noGemsTitle => 'अभी कोई रत्न नहीं';

  @override
  String noGemsBody(int count) {
    return 'तुमने आज इस खेल के $count मुफ़्त खेल खेल लिए। दूसरे खेलों में रत्न कमाओ, या कल फिर आओ!';
  }

  @override
  String get restingTitle => 'यह खेल आराम कर रहा है';

  @override
  String get restingBody => 'अभी कोई दूसरा खेल खेलो!';

  @override
  String get oops => 'उफ़!';

  @override
  String get startFailedBody => 'कुछ गड़बड़ हो गई। कोई रत्न खर्च नहीं हुआ। फिर से कोशिश करो।';

  @override
  String get playAgainTitle => 'फिर से खेलें?';

  @override
  String get playAgainBody => 'आज के मुफ़्त खेल खत्म हो गए।\nइस बार 1 रत्न लगेगा।';

  @override
  String get youHave => 'तुम्हारे पास ';

  @override
  String get notNow => 'अभी नहीं';

  @override
  String get useOneGem => '1 लगाओ ';

  @override
  String get backToGames => 'खेलों पर वापस';

  @override
  String get ok => 'ठीक है';

  @override
  String get freePlaysToday => 'आज के मुफ़्त खेल';

  @override
  String freePlaysRemaining(int remaining, int total) {
    return '$total में से $remaining बाकी';
  }

  @override
  String get nextRoundUsesGem => 'अगली बार 1 रत्न लगेगा';

  @override
  String get comeBackTomorrow => 'और मुफ़्त खेलों के लिए कल आना!';

  @override
  String get gameRestingNow => 'यह खेल अभी आराम कर रहा है';

  @override
  String get start => 'शुरू करो';

  @override
  String get startWithGem => 'शुरू करो  1';

  @override
  String get pause => 'रोको';

  @override
  String get paused => 'रुका हुआ';

  @override
  String get keepPlaying => 'खेलते रहो';

  @override
  String get soundOn => 'आवाज़ चालू';

  @override
  String get soundOff => 'आवाज़ बंद';

  @override
  String get games => 'खेल';

  @override
  String get progressSaved => 'तुम्हारे सितारे और रत्न सुरक्षित हैं।';

  @override
  String get cheerAmazing => 'कमाल!';

  @override
  String get cheerGreat => 'शाबाश!';

  @override
  String get cheerNice => 'बढ़िया खेला!';

  @override
  String scoreToEarnGem(int points) {
    return 'रत्न पाने के लिए $points अंक बनाओ!';
  }

  @override
  String youEarnedGems(int count) {
    return 'तुमने $count रत्न जीते!';
  }

  @override
  String get myGems => 'मेरे रत्न';

  @override
  String get again => 'फिर से';

  @override
  String get freePlaysDone => 'आज के मुफ़्त खेल खत्म।';

  @override
  String get creditBy => 'प्रस्तुति';

  @override
  String get settingsSoundSection => 'आवाज़ और छुअन';

  @override
  String get settingsSoundEffects => 'आवाज़ें';

  @override
  String get settingsMusic => 'संगीत';

  @override
  String get settingsVibration => 'कंपन';

  @override
  String get settingsLookSection => 'रूप';

  @override
  String get settingsTheme => 'थीम';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String get themeSystem => 'ऑटो';

  @override
  String get settingsGentleMotion => 'धीमी हलचल';

  @override
  String get settingsGentleMotionHint => 'कम उछलने वाली एनिमेशन';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get settingsPlaySection => 'खेल';

  @override
  String get settingsLittleKid => 'छोटे बच्चों का मोड';

  @override
  String get settingsLittleKidHint => 'धीमा, बड़ा, लंबा खेल';

  @override
  String get settingsHowToPlay => 'कैसे खेलें';

  @override
  String get settingsHowToPlayHint => 'चित्रों में छोटी सी गाइड';

  @override
  String get done => 'हो गया';

  @override
  String get htpPickTitle => 'एक खेल चुनो';

  @override
  String get htpPickBody => 'किसी खेल के कार्ड पर टैप करो, फिर \'शुरू करो\' दबाओ।';

  @override
  String get htpTapTitle => 'टैप वाले खेल';

  @override
  String get htpTapBody => 'हिलती चीज़ों को जल्दी से छुओ!';

  @override
  String get htpDragTitle => 'ड्रैग वाले खेल';

  @override
  String get htpDragBody => 'किसी चीज़ को पकड़ो, उंगली खिसकाओ और सही जगह पर छोड़ दो।';

  @override
  String get htpStarsTitle => 'सितारों से रत्न';

  @override
  String htpStarsBody(int points) {
    return 'हर सही चाल पर सितारे मिलते हैं। हर $points सितारे 1 रत्न बन जाते हैं!';
  }

  @override
  String get htpFreeTitle => 'मुफ़्त खेल';

  @override
  String htpFreeBody(int count) {
    return 'हर खेल रोज़ $count बार मुफ़्त है। उसके बाद हर बार 1 रत्न लगता है।';
  }

  @override
  String get htpFavTitle => 'पसंदीदा रखो';

  @override
  String get htpFavBody => 'किसी खेल के दिल पर टैप करो, वह \'पसंदीदा\' में मिलेगा।';

  @override
  String get htpNext => 'आगे';

  @override
  String get htpLetsPlay => 'चलो खेलें!';

  @override
  String htpStep(int current, int total) {
    return '$total में से कदम $current';
  }

  @override
  String get close => 'बंद करो';

  @override
  String get gameNotInHere => 'यहाँ नहीं!';

  @override
  String get gameWrongShape => 'गलत आकार!';

  @override
  String get gameTryAgain => 'फिर कोशिश करो!';

  @override
  String get gameNotHere => 'यहाँ नहीं!';

  @override
  String get gameNotThisOne => 'यह वाला नहीं!';

  @override
  String get gameSoClose => 'बस थोड़ा सा!';

  @override
  String get gamePerfect => 'एकदम सही!';

  @override
  String get gameOtherBucket => 'दूसरी बाल्टी!';

  @override
  String get gameShoot => 'फेंको!';

  @override
  String get gameTidyUp => 'सफ़ाई करो!';

  @override
  String get gameToys => 'खिलौने';

  @override
  String get gameBooks => 'किताबें';

  @override
  String get gameClothes => 'कपड़े';

  @override
  String gameOnlyLabel(String bin) {
    String _temp0 = intl.Intl.selectLogic(bin, {
      'toys': 'सिर्फ़ खिलौने!',
      'books': 'सिर्फ़ किताबें!',
      'other': 'सिर्फ़ कपड़े!',
    });
    return '$_temp0';
  }

  @override
  String get gameToyBox => 'खिलौने';

  @override
  String get gameApples => 'सेब';

  @override
  String get gameBananas => 'केले';

  @override
  String get gameOranges => 'संतरे';

  @override
  String gameCrateFor(String fruit) {
    String _temp0 = intl.Intl.selectLogic(fruit, {
      'apples': 'वह टोकरी सेब की है!',
      'bananas': 'वह टोकरी केलों की है!',
      'other': 'वह टोकरी संतरों की है!',
    });
    return '$_temp0';
  }

  @override
  String get gameOrder => 'ऑर्डर';

  @override
  String get gameFind => 'खोजो';

  @override
  String get gameMatchShapes => 'आकार मिलाओ!';

  @override
  String get gameMatchSocks => 'मोज़े मिलाओ!';

  @override
  String get gameFindTwin => 'इसका जोड़ा ढूँढो!';

  @override
  String get gameWatchBall => 'गेंद को देखो!';

  @override
  String get gameKeepWatching => 'देखते रहो...';

  @override
  String get gameWhereBall => 'गेंद कहाँ है?';

  @override
  String get gameFoundIt => 'मिल गई!';

  @override
  String get gameItWasHere => 'यह यहाँ थी!';

  @override
  String get gameGreatPattern => 'बढ़िया पैटर्न!';

  @override
  String get gameWhatNext => 'आगे क्या आएगा?';

  @override
  String progClean(int percent) {
    return '$percent% साफ़';
  }

  @override
  String progBalloons(int count) {
    return '$count गुब्बारे';
  }

  @override
  String progBalls(int count) {
    return '$count गेंदें';
  }

  @override
  String progTreasures(int count) {
    return '$count खज़ाने';
  }

  @override
  String progBaskets(int count) {
    return '$count बास्केट';
  }

  @override
  String progBlooms(int count) {
    return '$count फूल खिले';
  }

  @override
  String progButterflies(int count) {
    return '$count तितलियाँ';
  }

  @override
  String progFireflies(int count) {
    return '$count जुगनू';
  }

  @override
  String progFound(int count) {
    return '$count मिलीं';
  }

  @override
  String progMeals(int count) {
    return '$count बार खाना';
  }

  @override
  String progChicks(int count) {
    return '$count चूज़े';
  }

  @override
  String progFlowers(int count) {
    return '$count फूल';
  }

  @override
  String progOrders(int count) {
    return '$count ऑर्डर';
  }

  @override
  String progScoops(int count) {
    return '$count स्कूप';
  }

  @override
  String progGemsFound(int count) {
    return '$count रत्न मिले';
  }

  @override
  String progPatterns(int count) {
    return '$count पैटर्न';
  }

  @override
  String progSaved(int count) {
    return '$count बचाए';
  }

  @override
  String progLadybugs(int count) {
    return '$count लेडीबग';
  }

  @override
  String progCrossed(int count) {
    return '$count बार पार';
  }

  @override
  String progPearls(int count) {
    return '$count मोती';
  }

  @override
  String progYummyFish(int count) {
    return '$count मज़ेदार मछलियाँ';
  }

  @override
  String progFish(int count) {
    return '$count मछलियाँ';
  }

  @override
  String progShooed(int count) {
    return '$count भगाए';
  }

  @override
  String progDrops(int count) {
    return '$count बूँदें';
  }

  @override
  String progLanded(int count) {
    return '$count उतरे';
  }

  @override
  String progShapes(int count) {
    return '$count आकार';
  }

  @override
  String progPairs(int count) {
    return '$count जोड़े';
  }

  @override
  String progTidied(int count) {
    return '$count जमाए';
  }

  @override
  String progTurtles(int count) {
    return '$count कछुए सुरक्षित';
  }

  @override
  String progStars(int count) {
    return '$count सितारे';
  }

  @override
  String progWakeUps(int count) {
    return '$count बार जगाया';
  }

  @override
  String progWatered(int count) {
    return '$count को पानी दिया';
  }

  @override
  String get gamePondFishName => 'तालाब की मछलियाँ';

  @override
  String get gamePondFishGoal => 'मछलियों को टैप करके पकड़ो!';

  @override
  String get gamePondFishHowTo => 'तैरती मछली पर टैप करो और उसे टोकरी में डालो।';

  @override
  String get gameFlowerBasketName => 'फूलों की टोकरी';

  @override
  String get gameFlowerBasketGoal => 'खिलते ही फूल तोड़ो!';

  @override
  String get gameFlowerBasketHowTo => 'कली खुलने का इंतज़ार करो, फिर फूल पर टैप करो।';

  @override
  String get gameStarCollectorName => 'सितारे जमा करो';

  @override
  String get gameStarCollectorGoal => 'टिमटिमाते सितारे जमा करो!';

  @override
  String get gameStarCollectorHowTo => 'सितारों पर टैप करो। बड़े सुनहरे सितारे बहुत खास हैं!';

  @override
  String get gamePenguinFeastName => 'पेंगुइन की दावत';

  @override
  String get gamePenguinFeastGoal => 'भूखे नन्हे पेंगुइन को खाना खिलाओ!';

  @override
  String get gamePenguinFeastHowTo => 'उछलती मछली पर टैप करो, वह पेंगुइन के पास जाएगी।';

  @override
  String get gameFireflyName => 'जुगनू पकड़ो';

  @override
  String get gameFireflyGoal => 'रात के बगीचे को रोशन करो!';

  @override
  String get gameFireflyHowTo => 'चमकते जुगनुओं के उड़ने से पहले उन पर टैप करो।';

  @override
  String get gameBeachTreasuresName => 'समुद्र तट का खज़ाना';

  @override
  String get gameBeachTreasuresGoal => 'सीपियाँ और तारा मछली ढूँढो!';

  @override
  String get gameBeachTreasuresHowTo => 'रेत पर पड़े खज़ानों पर टैप करो। सुनहरी सीपियाँ बहुत खास हैं!';

  @override
  String get gameRaindropName => 'इंद्रधनुषी बूँदें';

  @override
  String get gameRaindropGoal => 'प्यासे दोस्त के लिए जार भरो!';

  @override
  String get gameRaindropHowTo => 'गिरती बूँदों पर टैप करके जार भरो।';

  @override
  String get gameRocketLaunchName => 'रॉकेट उड़ाओ';

  @override
  String get gameRocketLaunchGoal => 'रॉकेट को ग्रह पर उतारो!';

  @override
  String get gameRocketLaunchHowTo => 'जब तीर ग्रह की ओर हो, टैप करके रॉकेट छोड़ो!';

  @override
  String get gameBalloonParadeName => 'गुब्बारों की परेड';

  @override
  String get gameBalloonParadeGoal => 'उड़ते गुब्बारे फोड़ो!';

  @override
  String get gameBalloonParadeHowTo => 'गुब्बारों के उड़ जाने से पहले उन पर टैप करो।';

  @override
  String get gameBusyBeeName => 'मधुमक्खी का बगीचा';

  @override
  String get gameBusyBeeGoal => 'मधुमक्खियों के साथ फूल खिलाओ!';

  @override
  String get gameBusyBeeHowTo => 'जब मधुमक्खी कली पर बैठे, उस पर टैप करो और फूल खिलाओ।';

  @override
  String get gameHatchChickName => 'चूज़ा निकालो';

  @override
  String get gameHatchChickGoal => 'नन्हे चूज़ों को अंडे से निकालो!';

  @override
  String get gameHatchChickHowTo => 'हिलते अंडे पर कुछ बार टैप करो ताकि चूज़ा बाहर आए।';

  @override
  String get gameLadybugName => 'पत्ती पर लेडीबग';

  @override
  String get gameLadybugGoal => 'लेडीबग को पत्तियों से उड़ाओ!';

  @override
  String get gameLadybugHowTo => 'रेंगती लेडीबग पर टैप करो ताकि वह उड़ जाए। सुनहरी वाली बहुत खास हैं!';

  @override
  String get gameBasketballName => 'बास्केटबॉल चैलेंज';

  @override
  String get gameBasketballGoal => 'तीर से निशाना लगाकर बास्केट करो!';

  @override
  String get gameBasketballHowTo => 'जब तीर बास्केट की ओर हो, \'फेंको!\' पर टैप करो।';

  @override
  String get gameGemMineName => 'रत्न ढूँढो';

  @override
  String get gameGemMineGoal => 'डिब्बे तोड़कर रत्न ढूँढो!';

  @override
  String get gameGemMineHowTo => 'हथौड़े से डिब्बों पर टैप करो। जो डिब्बा निशान से मिलता है, उसमें रत्न है!';

  @override
  String get gameCupShuffleName => 'कप का खेल';

  @override
  String get gameCupShuffleGoal => 'कप के नीचे गेंद ढूँढो!';

  @override
  String get gameCupShuffleHowTo => 'गेंद को देखो, उसके कप पर नज़र रखो, फिर जहाँ वह छिपी है वहाँ टैप करो।';

  @override
  String get gamePatternEggsName => 'अंडों का पैटर्न';

  @override
  String get gamePatternEggsGoal => 'अगला अंडा ढूँढो!';

  @override
  String get gamePatternEggsHowTo => 'अंडों का पैटर्न देखो, फिर अगले अंडे पर टैप करो।';

  @override
  String get gameCleanRoomName => 'मेरा कमरा साफ़ करो';

  @override
  String get gameCleanRoomGoal => 'खिलौने, किताबें और कपड़े जगह पर रखो!';

  @override
  String get gameCleanRoomHowTo => 'बिखरी चीज़ पर टैप करके उसे जमाओ, या \'ड्रैग\' चुनकर उसे उसकी जगह ले जाओ।';

  @override
  String get gameButterflyName => 'तितली पकड़ो';

  @override
  String get gameButterflyGoal => 'तितलियों को उनके बगीचे तक पहुँचाओ!';

  @override
  String get gameButterflyHowTo => 'उड़ती तितली पर टैप करो, वह बगीचे में चली जाएगी।';

  @override
  String get gameWakeOwlsName => 'जागो, नन्हे उल्लू';

  @override
  String get gameWakeOwlsGoal => 'सोते उल्लुओं को जगाओ!';

  @override
  String get gameWakeOwlsHowTo => 'सोते उल्लू पर टैप करके उसे जगाओ और उड़ते देखो।';

  @override
  String get gameTurtleRescueName => 'नन्हे कछुए बचाओ';

  @override
  String get gameTurtleRescueGoal => 'नन्हे कछुओं को मूंगे की चट्टान तक पहुँचाओ!';

  @override
  String get gameTurtleRescueHowTo => 'नन्हे कछुए पर टैप करो, वह तैरकर अपने घर मूंगे की चट्टान तक जाएगा।';

  @override
  String get gamePearlDiverName => 'मोती गोताखोर';

  @override
  String get gamePearlDiverGoal => 'सीपियों से मोती जमा करो!';

  @override
  String get gamePearlDiverHowTo => 'जब सीप खुले और मोती दिखे, उस पर टैप करो!';

  @override
  String get gameIceCreamName => 'आइसक्रीम पकड़ो';

  @override
  String get gameIceCreamGoal => 'गिरते स्कूप पकड़ो!';

  @override
  String get gameIceCreamHowTo => 'हर स्कूप पकड़ने के लिए कोन को दाएँ-बाएँ खिसकाओ।';

  @override
  String get gameJellyfishName => 'चमकती जेलीफ़िश';

  @override
  String get gameJellyfishGoal => 'नन्हे गोताखोर को जेलीफ़िश से बचाओ!';

  @override
  String get gameJellyfishHowTo => 'हर चमकती जेलीफ़िश को स्क्रीन से बाहर खींचो और समुद्र रोशन करो।';

  @override
  String get gameBouncyBallsName => 'उछलती गेंदें';

  @override
  String get gameBouncyBallsGoal => 'हर गेंद को उसकी बाल्टी में डालो!';

  @override
  String get gameBouncyBallsHowTo => 'उछलती गेंद पकड़ो और उसी रंग की बाल्टी में छोड़ दो।';

  @override
  String get gameFruitMarketName => 'फलों का बाज़ार';

  @override
  String get gameFruitMarketGoal => 'फलों को सही टोकरी में रखो!';

  @override
  String get gameFruitMarketHowTo => 'ऑर्डर पूरा करने के लिए हर फल को उसकी टोकरी में खींचो।';

  @override
  String get gameTidyUpName => 'सफ़ाई का समय';

  @override
  String get gameTidyUpGoal => 'खिलौने, किताबें और कपड़े जगह पर रखो!';

  @override
  String get gameTidyUpHowTo => 'हर चीज़ को उसके नाम वाली जगह पर खींचो।';

  @override
  String get gameShapeBoxName => 'आकारों का डिब्बा';

  @override
  String get gameShapeBoxGoal => 'हर आकार को उसके छेद में डालो!';

  @override
  String get gameShapeBoxHowTo => 'गोले, चौकोर और त्रिकोण को उनके जैसे छेदों में खींचो।';

  @override
  String get gameSockPairsName => 'मोज़ों के जोड़े';

  @override
  String get gameSockPairsGoal => 'हर मोज़े का जोड़ा ढूँढो!';

  @override
  String get gameSockPairsHowTo => 'हर मोज़े को उस दराज़ में खींचो जिसमें उसका जोड़ीदार मोज़ा है।';

  @override
  String get gameWaterPlantsName => 'पौधों को पानी दो';

  @override
  String get gameWaterPlantsGoal => 'प्यासे पौधों को पानी देकर खिलाओ!';

  @override
  String get gameWaterPlantsHowTo => 'पानी का डिब्बा प्यासे पौधे के ऊपर ले जाओ और वहीं रोके रखो।';

  @override
  String get gameFeedPenguinName => 'पेंगुइन को खिलाओ';

  @override
  String get gameFeedPenguinGoal => 'पेंगुइन को उसकी पसंद की सारी मछलियाँ दो!';

  @override
  String get gameFeedPenguinHowTo => 'बाल्टी से मछली खींचकर भूखे पेंगुइन तक ले जाओ।';

  @override
  String get gamePondPathName => 'तालाब का रास्ता';

  @override
  String get gamePondPathGoal => 'मेंढक के लिए पत्थरों का रास्ता बनाओ!';

  @override
  String get gamePondPathHowTo => 'हर पत्थर को उसी आकार की खाली जगह में खींचो।';

  @override
  String get gameSleepingMonsterName => 'राक्षस को मत जगाओ';

  @override
  String get gameSleepingMonsterGoal => 'बच्चों को भगाओ, वरना पापा जाग जाएँगे!';

  @override
  String get gameSleepingMonsterHowTo => 'नन्हे राक्षसों को सोते राक्षस को छूने से पहले स्क्रीन से बाहर खींचो या झटको।';

  @override
  String get filterOthers => 'अन्य';

  @override
  String get moreGamesSoon => 'और खेल जल्द आ रहे हैं!';

  @override
  String get gameTryAnother => 'दूसरी जगह आज़माओ!';

  @override
  String get gameWrongColor => 'एक जैसा रंग ढूँढो!';

  @override
  String get gameColorMatch => 'रंग मिलाओ!';

  @override
  String get gameRecycle => 'रीसायकल करो!';

  @override
  String get gameNotHungry => 'यह मेरा खाना नहीं!';

  @override
  String get gameSnackTime => 'खाने का समय!';

  @override
  String get gameTooWarm => 'इसके लिए बहुत गर्मी है!';

  @override
  String get gameTooCold => 'इसके लिए बहुत ठंड है!';

  @override
  String get gameSummerWinter => 'गर्मी या सर्दी?';

  @override
  String get gameSummer => 'गर्मी';

  @override
  String get gameWinter => 'सर्दी';

  @override
  String get gameThatsNight => 'यह तो रात का है!';

  @override
  String get gameThatsDay => 'यह तो दिन का है!';

  @override
  String get gameDayNight => 'दिन या रात?';

  @override
  String get gameParkCars => 'गाड़ियाँ खड़ी करो!';

  @override
  String get gameMailTime => 'चिट्ठियाँ पहुँचाओ!';

  @override
  String get gameTooSmall => 'यह तो छोटा है!';

  @override
  String get gameTooBig => 'यह तो बड़ा है!';

  @override
  String get gameBigSmall => 'बड़ा या छोटा?';

  @override
  String get gameBig => 'बड़ा';

  @override
  String get gameSmall => 'छोटा';

  @override
  String get gameFindShadow => 'परछाइयाँ ढूँढो!';

  @override
  String get gameJigsaw => 'तस्वीर पूरी करो!';

  @override
  String get gameSnowman => 'स्नोमैन बनाओ!';

  @override
  String get gameDressBear => 'भालू को कपड़े पहनाओ!';

  @override
  String get gamePizza => 'टॉपिंग लगाओ!';

  @override
  String get gameCake => 'मोमबत्तियाँ लगाओ!';

  @override
  String get gameGarden => 'बीज बोओ!';

  @override
  String get gameMemory => 'जोड़े ढूँढो!';

  @override
  String progPopped(int count) {
    return '$count फूटे';
  }

  @override
  String progHellos(int count) {
    return '$count नमस्ते';
  }

  @override
  String progFireworks(int count) {
    return '$count आतिशबाज़ियाँ';
  }

  @override
  String progApples(int count) {
    return '$count सेब';
  }

  @override
  String progSnowflakes(int count) {
    return '$count बर्फ़ के फाहे';
  }

  @override
  String progPopcorn(int count) {
    return '$count पॉपकॉर्न';
  }

  @override
  String progLeaves(int count) {
    return '$count पत्ते';
  }

  @override
  String progKites(int count) {
    return '$count पतंगें';
  }

  @override
  String progHops(int count) {
    return '$count छलाँगें';
  }

  @override
  String progQuacks(int count) {
    return '$count क्वैक';
  }

  @override
  String progSorted(int count) {
    return '$count छाँटे';
  }

  @override
  String progSnacks(int count) {
    return '$count खाने';
  }

  @override
  String progParked(int count) {
    return '$count खड़ी कीं';
  }

  @override
  String progLetters(int count) {
    return '$count चिट्ठियाँ';
  }

  @override
  String progMatched(int count) {
    return '$count मिलाए';
  }

  @override
  String progPuzzles(int count) {
    return '$count पहेलियाँ';
  }

  @override
  String progSnowmen(int count) {
    return '$count स्नोमैन';
  }

  @override
  String progOutfits(int count) {
    return '$count पोशाकें';
  }

  @override
  String progPizzas(int count) {
    return '$count पिज़्ज़ा';
  }

  @override
  String progCakes(int count) {
    return '$count केक';
  }

  @override
  String progRight(int count) {
    return '$count सही';
  }

  @override
  String quizFindShape(String shape) {
    String _temp0 = intl.Intl.selectLogic(shape, {
      'circle': 'गोला ढूँढो!',
      'square': 'चौकोर ढूँढो!',
      'triangle': 'तिकोना ढूँढो!',
      'star': 'तारा ढूँढो!',
      'heart': 'दिल ढूँढो!',
      'rectangle': 'आयत ढूँढो!',
      'oval': 'अंडाकार ढूँढो!',
      'other': 'डायमंड ढूँढो!',
    });
    return '$_temp0';
  }

  @override
  String quizFindColor(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'red': 'लाल कौन सा है?',
      'yellow': 'पीला कौन सा है?',
      'blue': 'नीला कौन सा है?',
      'green': 'हरा कौन सा है?',
      'orange': 'नारंगी कौन सा है?',
      'purple': 'बैंगनी कौन सा है?',
      'pink': 'गुलाबी कौन सा है?',
      'other': 'भूरा कौन सा है?',
    });
    return '$_temp0';
  }

  @override
  String quizFindAnimal(String animal) {
    String _temp0 = intl.Intl.selectLogic(animal, {
      'cat': 'बिल्ली कहाँ है?',
      'dog': 'कुत्ता कहाँ है?',
      'bunny': 'खरगोश कहाँ है?',
      'duck': 'बत्तख कहाँ है?',
      'pig': 'सूअर कहाँ है?',
      'cow': 'गाय कहाँ है?',
      'sheep': 'भेड़ कहाँ है?',
      'fish': 'मछली कहाँ है?',
      'bee': 'मधुमक्खी कहाँ है?',
      'penguin': 'पेंगुइन कहाँ है?',
      'frog': 'मेंढक कहाँ है?',
      'turtle': 'कछुआ कहाँ है?',
      'owl': 'उल्लू कहाँ है?',
      'other': 'लेडीबग कहाँ है?',
    });
    return '$_temp0';
  }

  @override
  String quizFindFruit(String fruit) {
    String _temp0 = intl.Intl.selectLogic(fruit, {
      'apple': 'सेब ढूँढो!',
      'banana': 'केला ढूँढो!',
      'orange': 'संतरा ढूँढो!',
      'grapes': 'अंगूर ढूँढो!',
      'strawberry': 'स्ट्रॉबेरी ढूँढो!',
      'watermelon': 'तरबूज़ ढूँढो!',
      'pear': 'नाशपाती ढूँढो!',
      'other': 'चेरी ढूँढो!',
    });
    return '$_temp0';
  }

  @override
  String quizFeeling(String feeling) {
    String _temp0 = intl.Intl.selectLogic(feeling, {
      'happy': 'कौन खुश है?',
      'sad': 'कौन उदास है?',
      'surprised': 'कौन हैरान है?',
      'sleepy': 'किसे नींद आ रही है?',
      'other': 'कौन मस्ती कर रहा है?',
    });
    return '$_temp0';
  }

  @override
  String quizFindLetter(String letter) {
    return 'अक्षर $letter ढूँढो!';
  }

  @override
  String quizFindNumber(int number) {
    return 'संख्या $number ढूँढो!';
  }

  @override
  String get quizHowMany => 'कितने हैं?';

  @override
  String get quizBiggest => 'सबसे बड़े वाले को छुओ!';

  @override
  String get quizSmallest => 'सबसे छोटे वाले को छुओ!';

  @override
  String get quizOddOne => 'कौन सा अलग है?';

  @override
  String get quizWhichShadow => 'इसकी परछाई कौन सी है?';

  @override
  String get quizMix => 'मिलकर कौन सा रंग बनेगा?';

  @override
  String get quizMore => 'किस प्लेट में ज़्यादा हैं?';

  @override
  String get quizFewer => 'किस प्लेट में कम हैं?';

  @override
  String get quizWhatNext => 'आगे क्या आएगा?';

  @override
  String get gameBubbleBathName => 'बबल बाथ';

  @override
  String get gameBubbleBathGoal => 'नहाने के बुलबुले फोड़ो!';

  @override
  String get gameBubbleBathHowTo => 'ऊपर उड़ते बुलबुलों को छुओ। बत्तख वाला बुलबुला ढूँढो!';

  @override
  String get gamePeekabooName => 'झाँकते खरगोश';

  @override
  String get gamePeekabooGoal => 'खरगोशों को नमस्ते कहो!';

  @override
  String get gamePeekabooHowTo => 'जब खरगोश बिल से झाँके, उसे छुओ।';

  @override
  String get gameFireworksName => 'आतिशबाज़ी की रात';

  @override
  String get gameFireworksGoal => 'रात का आसमान चमकाओ!';

  @override
  String get gameFireworksHowTo => 'छोटे रॉकेट छुओ और आतिशबाज़ी देखो।';

  @override
  String get gameOrchardName => 'सेब तोड़ो';

  @override
  String get gameOrchardGoal => 'टोकरी सेबों से भर दो!';

  @override
  String get gameOrchardHowTo => 'पेड़ पर लगे लाल सेबों को छूकर तोड़ो।';

  @override
  String get gameSnowflakeName => 'बर्फ़ का नाच';

  @override
  String get gameSnowflakeGoal => 'नाचते बर्फ़ के फाहे पकड़ो!';

  @override
  String get gameSnowflakeHowTo => 'ज़मीन पर गिरने से पहले फाहों को छुओ।';

  @override
  String get gamePopcornName => 'पॉपकॉर्न पार्टी';

  @override
  String get gamePopcornGoal => 'उछलते पॉपकॉर्न पकड़ो!';

  @override
  String get gamePopcornHowTo => 'बर्तन से उछलते पॉपकॉर्न को छुओ।';

  @override
  String get gameLeavesName => 'गिरते पत्ते';

  @override
  String get gameLeavesGoal => 'पतझड़ के पत्ते पकड़ो!';

  @override
  String get gameLeavesHowTo => 'पेड़ से गिरते पत्तों को छुओ।';

  @override
  String get gameKitesName => 'पतंग उत्सव';

  @override
  String get gameKitesGoal => 'पतंगों को नचाओ!';

  @override
  String get gameKitesHowTo => 'हवा में उड़ती पतंगों को छुओ।';

  @override
  String get gameSheepName => 'भेड़ की छलाँग';

  @override
  String get gameSheepGoal => 'भेड़ों को बाड़ कूदने में मदद करो!';

  @override
  String get gameSheepHowTo => 'बाड़ के पास भेड़ को छुओ, वह कूद जाएगी।';

  @override
  String get gameDucksName => 'बत्तखों की नदी';

  @override
  String get gameDucksGoal => 'तैरती बत्तखों को नमस्ते कहो!';

  @override
  String get gameDucksHowTo => 'धारा में तैरती बत्तखों को छुओ।';

  @override
  String get gameCrayonCupsName => 'रंगों के डिब्बे';

  @override
  String get gameCrayonCupsGoal => 'रंगों को डिब्बों में रखो!';

  @override
  String get gameCrayonCupsHowTo => 'हर चीज़ को उसी रंग के डिब्बे में खींचो।';

  @override
  String get gameRecycleName => 'रीसायकल हेल्पर';

  @override
  String get gameRecycleGoal => 'कचरा छाँटने में मदद करो!';

  @override
  String get gameRecycleHowTo => 'काग़ज़, प्लास्टिक और काँच को एक जैसी तस्वीर वाले डिब्बे में खींचो।';

  @override
  String get gameSnacksName => 'खाने का समय';

  @override
  String get gameSnacksGoal => 'हर पालतू को उसका खाना दो!';

  @override
  String get gameSnacksHowTo => 'हर खाने को उस जानवर तक खींचो जिसे वह पसंद है।';

  @override
  String get gameSeasonsName => 'गर्मी या सर्दी';

  @override
  String get gameSeasonsGoal => 'गर्मी और सर्दी की चीज़ें छाँटो!';

  @override
  String get gameSeasonsHowTo => 'हर चीज़ को धूप वाली या बर्फ़ वाली तरफ़ खींचो।';

  @override
  String get gameDayNightName => 'दिन या रात';

  @override
  String get gameDayNightGoal => 'क्या दिन का है और क्या रात का?';

  @override
  String get gameDayNightHowTo => 'हर तस्वीर को दिन या रात के आसमान में खींचो।';

  @override
  String get gameGarageName => 'गाड़ियाँ पार्क करो';

  @override
  String get gameGarageGoal => 'हर गाड़ी को घर पहुँचाओ!';

  @override
  String get gameGarageHowTo => 'हर गाड़ी को उसी रंग के दरवाज़े वाले गैराज में खींचो।';

  @override
  String get gameMailName => 'छोटा डाकिया';

  @override
  String get gameMailGoal => 'आकार देखकर चिट्ठियाँ पहुँचाओ!';

  @override
  String get gameMailHowTo => 'हर चिट्ठी को उसके टिकट जैसे आकार वाले डिब्बे में खींचो।';

  @override
  String get gameBigSmallName => 'बड़ा या छोटा';

  @override
  String get gameBigSmallGoal => 'बड़ी और छोटी चीज़ें छाँटो!';

  @override
  String get gameBigSmallHowTo => 'बड़ी चीज़ें बड़े डिब्बे में, छोटी चीज़ें छोटे डिब्बे में खींचो।';

  @override
  String get gameShadowName => 'परछाई मिलाओ';

  @override
  String get gameShadowGoal => 'हर तस्वीर को उसकी परछाई से मिलाओ!';

  @override
  String get gameShadowHowTo => 'हर तस्वीर को एक जैसे आकार वाली परछाई पर खींचो।';

  @override
  String get gameJigsawName => 'पहेली का मज़ा';

  @override
  String get gameJigsawGoal => 'तस्वीर को फिर से जोड़ो!';

  @override
  String get gameJigsawHowTo => 'हर टुकड़े को फ़्रेम में उसकी जगह पर खींचो।';

  @override
  String get gameSnowmanName => 'स्नोमैन बनाओ';

  @override
  String get gameSnowmanGoal => 'एक खुशहाल स्नोमैन बनाओ!';

  @override
  String get gameSnowmanHowTo => 'बर्फ़ के गोले, टोपी और मफ़लर को उनकी जगह पर खींचो।';

  @override
  String get gameDressBearName => 'भालू को सजाओ';

  @override
  String get gameDressBearGoal => 'टेडी को सैर के लिए तैयार करो!';

  @override
  String get gameDressBearHowTo => 'टोपी, चश्मा, मफ़लर और जूते भालू पर खींचो।';

  @override
  String get gamePizzaName => 'पिज़्ज़ा शेफ़';

  @override
  String get gamePizzaGoal => 'स्वादिष्ट पिज़्ज़ा बनाओ!';

  @override
  String get gamePizzaHowTo => 'टॉपिंग को पिज़्ज़ा पर हर जगह खींचो।';

  @override
  String get gameCakeName => 'जन्मदिन का केक';

  @override
  String get gameCakeGoal => 'जन्मदिन का केक सजाओ!';

  @override
  String get gameCakeHowTo => 'मोमबत्तियों को केक पर खींचो, वे जल जाएँगी।';

  @override
  String get gameGardenName => 'नन्हा माली';

  @override
  String get gameGardenGoal => 'फूलों का बगीचा उगाओ!';

  @override
  String get gameGardenHowTo => 'बीज के पैकेट गड्ढों में खींचो और फूल उगाओ।';

  @override
  String get gameShapeFinderName => 'आकार खोजो';

  @override
  String get gameShapeFinderGoal => 'गोला, तारा और भी आकार सीखो!';

  @override
  String get gameShapeFinderHowTo => 'जो आकार पूछा जाए, उसे छुओ।';

  @override
  String get gameColorFinderName => 'रंग खोजो';

  @override
  String get gameColorFinderGoal => 'रंग सीखो!';

  @override
  String get gameColorFinderHowTo => 'जो रंग पूछा जाए, उसी रंग के धब्बे को छुओ।';

  @override
  String get gameAnimalsName => 'जानवर दोस्त';

  @override
  String get gameAnimalsGoal => 'खेत और पालतू जानवरों से मिलो!';

  @override
  String get gameAnimalsHowTo => 'जो जानवर पूछा जाए, उसे छुओ।';

  @override
  String get gameCountName => 'मेरे साथ गिनो';

  @override
  String get gameCountGoal => '1 से 9 तक गिनो!';

  @override
  String get gameCountHowTo => 'फल गिनो, फिर सही संख्या को छुओ।';

  @override
  String get gameSizesName => 'सबसे बड़ा, सबसे छोटा';

  @override
  String get gameSizesGoal => 'बड़ा और छोटा पहचानो!';

  @override
  String get gameSizesHowTo => 'जैसा पूछा जाए, सबसे बड़े या सबसे छोटे को छुओ।';

  @override
  String get gameOddOneName => 'अलग कौन';

  @override
  String get gameOddOneGoal => 'जो अलग है उसे ढूँढो!';

  @override
  String get gameOddOneHowTo => 'सारे कार्ड देखो और जो मेल न खाए उसे छुओ।';

  @override
  String get gameMemoryName => 'याद का खेल';

  @override
  String get gameMemoryGoal => 'जानवरों के जोड़े ढूँढो!';

  @override
  String get gameMemoryHowTo => 'दो कार्ड छूकर पलटो। सारे जोड़े ढूँढो!';

  @override
  String get gameLettersName => 'अक्षर खोजो';

  @override
  String get gameLettersGoal => 'ABC सीखो!';

  @override
  String get gameLettersHowTo => 'बड़े अक्षर जैसा अक्षर वाला ब्लॉक ढूँढो।';

  @override
  String get gameNumbersName => 'संख्या खोजो';

  @override
  String get gameNumbersGoal => 'संख्याएँ सीखो!';

  @override
  String get gameNumbersHowTo => 'बिंदु गिनो और उस संख्या वाले ब्लॉक को छुओ।';

  @override
  String get gameWhoseShadowName => 'किसकी परछाई?';

  @override
  String get gameWhoseShadowGoal => 'कौन सी परछाई किसकी है?';

  @override
  String get gameWhoseShadowHowTo => 'जानवर को देखो और उसकी परछाई को छुओ।';

  @override
  String get gameColorMixName => 'रंग मिलाओ';

  @override
  String get gameColorMixGoal => 'देखो रंग मिलकर क्या बनाते हैं!';

  @override
  String get gameColorMixHowTo => 'दो रंग मिलते हैं। जो रंग बनेगा उसे छुओ।';

  @override
  String get gameFeelingsName => 'भावनाओं के चेहरे';

  @override
  String get gameFeelingsGoal => 'खुश, उदास और भी भावनाएँ सीखो!';

  @override
  String get gameFeelingsHowTo => 'जो भावना पूछी जाए, वह दिखाने वाले चेहरे को छुओ।';

  @override
  String get gameMoreLessName => 'ज़्यादा या कम';

  @override
  String get gameMoreLessGoal => 'किसमें ज़्यादा? किसमें कम?';

  @override
  String get gameMoreLessHowTo => 'दोनों प्लेटें देखो और जो पूछी जाए उसे छुओ।';

  @override
  String get gameFruitsName => 'मज़ेदार फल';

  @override
  String get gameFruitsGoal => 'फलों के नाम सीखो!';

  @override
  String get gameFruitsHowTo => 'जो फल पूछा जाए, उसे छुओ।';

  @override
  String get gameWhatNextName => 'आगे क्या?';

  @override
  String get gameWhatNextGoal => 'पैटर्न पूरा करो!';

  @override
  String get gameWhatNextHowTo => 'पैटर्न देखो और आगे आने वाले आकार को छुओ।';
}
