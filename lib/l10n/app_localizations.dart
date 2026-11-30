import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('es'), Locale('fr'), Locale('hi')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Tap & Drag Games : Kids'**
  String get appTitle;

  /// First line of the colourful title sign. Each word gets its own colour.
  ///
  /// In en, this message translates to:
  /// **'Tap & Drag'**
  String get homeTitleLine1;

  /// Second line of the title sign.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get homeTitleLine2;

  /// Screen-reader label for the title sign.
  ///
  /// In en, this message translates to:
  /// **'Tap and Drag Games'**
  String get homeTitleSemantics;

  /// Big home button; may use a line break.
  ///
  /// In en, this message translates to:
  /// **'Play\nGames'**
  String get homePlayGames;

  /// No description provided for @homeRewards.
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get homeRewards;

  /// No description provided for @rewardsTitle.
  ///
  /// In en, this message translates to:
  /// **'My Rewards'**
  String get rewardsTitle;

  /// No description provided for @rewardsGemsSaved.
  ///
  /// In en, this message translates to:
  /// **'gems saved'**
  String get rewardsGemsSaved;

  /// No description provided for @rewardsStarsToday.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 star today} other{{count} stars today}}'**
  String rewardsStarsToday(int count);

  /// No description provided for @rewardsStarsPerGem.
  ///
  /// In en, this message translates to:
  /// **'Every {points} stars = 1 gem'**
  String rewardsStarsPerGem(int points);

  /// No description provided for @rewardsFreePlaysPerDay.
  ///
  /// In en, this message translates to:
  /// **'{count} free plays per game each day'**
  String rewardsFreePlaysPerDay(int count);

  /// No description provided for @rewardsYay.
  ///
  /// In en, this message translates to:
  /// **'Yay!'**
  String get rewardsYay;

  /// No description provided for @hubTitle.
  ///
  /// In en, this message translates to:
  /// **'Tap & Drag Games'**
  String get hubTitle;

  /// No description provided for @hubSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a game and play!'**
  String get hubSubtitle;

  /// No description provided for @filterTap.
  ///
  /// In en, this message translates to:
  /// **'Tap'**
  String get filterTap;

  /// No description provided for @filterDrag.
  ///
  /// In en, this message translates to:
  /// **'Drag'**
  String get filterDrag;

  /// No description provided for @filterFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get filterFavorites;

  /// Game type tag, and the Tap mode button.
  ///
  /// In en, this message translates to:
  /// **'Tap'**
  String get interactionTap;

  /// Game type tag, and the Drag mode button.
  ///
  /// In en, this message translates to:
  /// **'Drag'**
  String get interactionDrag;

  /// No description provided for @interactionTapDrag.
  ///
  /// In en, this message translates to:
  /// **'Tap + Drag'**
  String get interactionTapDrag;

  /// No description provided for @favoriteAdd.
  ///
  /// In en, this message translates to:
  /// **'Add favorite'**
  String get favoriteAdd;

  /// No description provided for @favoriteRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove favorite'**
  String get favoriteRemove;

  /// No description provided for @freePlaysLeftToday.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 free play left today} other{{count} free plays left today}}'**
  String freePlaysLeftToday(int count);

  /// No description provided for @nextPlayCostsGem.
  ///
  /// In en, this message translates to:
  /// **'Next play costs 1 gem'**
  String get nextPlayCostsGem;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @resting.
  ///
  /// In en, this message translates to:
  /// **'Resting'**
  String get resting;

  /// No description provided for @favoritesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Tap a heart to save your favorite games here!'**
  String get favoritesEmpty;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @gemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 gem} other{{count} gems}}'**
  String gemsCount(int count);

  /// No description provided for @noGemsTitle.
  ///
  /// In en, this message translates to:
  /// **'No gems right now'**
  String get noGemsTitle;

  /// No description provided for @noGemsBody.
  ///
  /// In en, this message translates to:
  /// **'You used your {count} free plays of this game today. Earn gems in other games, or come back tomorrow!'**
  String noGemsBody(int count);

  /// No description provided for @restingTitle.
  ///
  /// In en, this message translates to:
  /// **'This game is resting'**
  String get restingTitle;

  /// No description provided for @restingBody.
  ///
  /// In en, this message translates to:
  /// **'Try another game for now!'**
  String get restingBody;

  /// No description provided for @oops.
  ///
  /// In en, this message translates to:
  /// **'Oops!'**
  String get oops;

  /// No description provided for @startFailedBody.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. No gems were used. Please try again.'**
  String get startFailedBody;

  /// No description provided for @playAgainTitle.
  ///
  /// In en, this message translates to:
  /// **'Play again?'**
  String get playAgainTitle;

  /// No description provided for @playAgainBody.
  ///
  /// In en, this message translates to:
  /// **'Free plays are used up for today.\nThis round uses 1 gem.'**
  String get playAgainBody;

  /// Followed by a gem icon and the balance.
  ///
  /// In en, this message translates to:
  /// **'You have '**
  String get youHave;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// Followed by a gem icon.
  ///
  /// In en, this message translates to:
  /// **'Use 1 '**
  String get useOneGem;

  /// No description provided for @backToGames.
  ///
  /// In en, this message translates to:
  /// **'Back to games'**
  String get backToGames;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @freePlaysToday.
  ///
  /// In en, this message translates to:
  /// **'Free plays today'**
  String get freePlaysToday;

  /// No description provided for @freePlaysRemaining.
  ///
  /// In en, this message translates to:
  /// **'{remaining} of {total} left'**
  String freePlaysRemaining(int remaining, int total);

  /// No description provided for @nextRoundUsesGem.
  ///
  /// In en, this message translates to:
  /// **'Next round uses 1 gem'**
  String get nextRoundUsesGem;

  /// No description provided for @comeBackTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Come back tomorrow for more free plays!'**
  String get comeBackTomorrow;

  /// No description provided for @gameRestingNow.
  ///
  /// In en, this message translates to:
  /// **'This game is resting right now'**
  String get gameRestingNow;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// Followed by a gem icon.
  ///
  /// In en, this message translates to:
  /// **'Start  1'**
  String get startWithGem;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @paused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get paused;

  /// No description provided for @keepPlaying.
  ///
  /// In en, this message translates to:
  /// **'Keep playing'**
  String get keepPlaying;

  /// No description provided for @soundOn.
  ///
  /// In en, this message translates to:
  /// **'Sound on'**
  String get soundOn;

  /// No description provided for @soundOff.
  ///
  /// In en, this message translates to:
  /// **'Sound off'**
  String get soundOff;

  /// No description provided for @games.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get games;

  /// No description provided for @progressSaved.
  ///
  /// In en, this message translates to:
  /// **'Your stars and gems are saved.'**
  String get progressSaved;

  /// No description provided for @cheerAmazing.
  ///
  /// In en, this message translates to:
  /// **'Amazing!'**
  String get cheerAmazing;

  /// No description provided for @cheerGreat.
  ///
  /// In en, this message translates to:
  /// **'Great job!'**
  String get cheerGreat;

  /// No description provided for @cheerNice.
  ///
  /// In en, this message translates to:
  /// **'Nice playing!'**
  String get cheerNice;

  /// No description provided for @scoreToEarnGem.
  ///
  /// In en, this message translates to:
  /// **'Score {points} to earn a gem!'**
  String scoreToEarnGem(int points);

  /// No description provided for @youEarnedGems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You earned 1 gem!} other{You earned {count} gems!}}'**
  String youEarnedGems(int count);

  /// No description provided for @myGems.
  ///
  /// In en, this message translates to:
  /// **'My gems'**
  String get myGems;

  /// No description provided for @again.
  ///
  /// In en, this message translates to:
  /// **'Again'**
  String get again;

  /// No description provided for @freePlaysDone.
  ///
  /// In en, this message translates to:
  /// **'Free plays are done for today.'**
  String get freePlaysDone;

  /// Above the studio name on the splash screen.
  ///
  /// In en, this message translates to:
  /// **'by'**
  String get creditBy;

  /// No description provided for @settingsSoundSection.
  ///
  /// In en, this message translates to:
  /// **'Sound & touch'**
  String get settingsSoundSection;

  /// No description provided for @settingsSoundEffects.
  ///
  /// In en, this message translates to:
  /// **'Sound effects'**
  String get settingsSoundEffects;

  /// No description provided for @settingsMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get settingsMusic;

  /// No description provided for @settingsVibration.
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get settingsVibration;

  /// No description provided for @settingsLookSection.
  ///
  /// In en, this message translates to:
  /// **'Look'**
  String get settingsLookSection;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// Follow the device light/dark setting.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get themeSystem;

  /// No description provided for @settingsGentleMotion.
  ///
  /// In en, this message translates to:
  /// **'Gentle motion'**
  String get settingsGentleMotion;

  /// No description provided for @settingsGentleMotionHint.
  ///
  /// In en, this message translates to:
  /// **'fewer bouncy animations'**
  String get settingsGentleMotionHint;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsPlaySection.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get settingsPlaySection;

  /// No description provided for @settingsLittleKid.
  ///
  /// In en, this message translates to:
  /// **'Little-kid mode'**
  String get settingsLittleKid;

  /// No description provided for @settingsLittleKidHint.
  ///
  /// In en, this message translates to:
  /// **'slower, bigger, longer rounds'**
  String get settingsLittleKidHint;

  /// No description provided for @settingsHowToPlay.
  ///
  /// In en, this message translates to:
  /// **'How to play'**
  String get settingsHowToPlay;

  /// No description provided for @settingsHowToPlayHint.
  ///
  /// In en, this message translates to:
  /// **'a quick picture guide'**
  String get settingsHowToPlayHint;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @htpPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a game'**
  String get htpPickTitle;

  /// No description provided for @htpPickBody.
  ///
  /// In en, this message translates to:
  /// **'Tap a game card, then press Start.'**
  String get htpPickBody;

  /// No description provided for @htpTapTitle.
  ///
  /// In en, this message translates to:
  /// **'Tap games'**
  String get htpTapTitle;

  /// No description provided for @htpTapBody.
  ///
  /// In en, this message translates to:
  /// **'Touch the things that move, as quickly as you can!'**
  String get htpTapBody;

  /// No description provided for @htpDragTitle.
  ///
  /// In en, this message translates to:
  /// **'Drag games'**
  String get htpDragTitle;

  /// No description provided for @htpDragBody.
  ///
  /// In en, this message translates to:
  /// **'Hold a thing, slide your finger, and let go in the right place.'**
  String get htpDragBody;

  /// No description provided for @htpStarsTitle.
  ///
  /// In en, this message translates to:
  /// **'Stars make gems'**
  String get htpStarsTitle;

  /// No description provided for @htpStarsBody.
  ///
  /// In en, this message translates to:
  /// **'Every good move gives you stars. Every {points} stars turn into 1 gem!'**
  String htpStarsBody(int points);

  /// No description provided for @htpFreeTitle.
  ///
  /// In en, this message translates to:
  /// **'Free plays'**
  String get htpFreeTitle;

  /// No description provided for @htpFreeBody.
  ///
  /// In en, this message translates to:
  /// **'Every game has {count} free plays each day. After that, a round uses 1 gem.'**
  String htpFreeBody(int count);

  /// No description provided for @htpFavTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep favorites'**
  String get htpFavTitle;

  /// No description provided for @htpFavBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on a game to find it fast in Favorites.'**
  String get htpFavBody;

  /// No description provided for @htpNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get htpNext;

  /// No description provided for @htpLetsPlay.
  ///
  /// In en, this message translates to:
  /// **'Let\'s play!'**
  String get htpLetsPlay;

  /// No description provided for @htpStep.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String htpStep(int current, int total);

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @gameNotInHere.
  ///
  /// In en, this message translates to:
  /// **'Not in here!'**
  String get gameNotInHere;

  /// No description provided for @gameWrongShape.
  ///
  /// In en, this message translates to:
  /// **'Wrong shape!'**
  String get gameWrongShape;

  /// No description provided for @gameTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again!'**
  String get gameTryAgain;

  /// No description provided for @gameNotHere.
  ///
  /// In en, this message translates to:
  /// **'Not here!'**
  String get gameNotHere;

  /// No description provided for @gameNotThisOne.
  ///
  /// In en, this message translates to:
  /// **'Not this one!'**
  String get gameNotThisOne;

  /// No description provided for @gameSoClose.
  ///
  /// In en, this message translates to:
  /// **'So close!'**
  String get gameSoClose;

  /// No description provided for @gamePerfect.
  ///
  /// In en, this message translates to:
  /// **'Perfect!'**
  String get gamePerfect;

  /// No description provided for @gameOtherBucket.
  ///
  /// In en, this message translates to:
  /// **'Other bucket!'**
  String get gameOtherBucket;

  /// No description provided for @gameShoot.
  ///
  /// In en, this message translates to:
  /// **'Shoot!'**
  String get gameShoot;

  /// No description provided for @gameTidyUp.
  ///
  /// In en, this message translates to:
  /// **'Tidy up!'**
  String get gameTidyUp;

  /// No description provided for @gameToys.
  ///
  /// In en, this message translates to:
  /// **'Toys'**
  String get gameToys;

  /// No description provided for @gameBooks.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get gameBooks;

  /// No description provided for @gameClothes.
  ///
  /// In en, this message translates to:
  /// **'Clothes'**
  String get gameClothes;

  /// No description provided for @gameOnlyLabel.
  ///
  /// In en, this message translates to:
  /// **'{bin, select, toys{Toys only!} books{Books only!} other{Clothes only!}}'**
  String gameOnlyLabel(String bin);

  /// Written on the toy box.
  ///
  /// In en, this message translates to:
  /// **'TOYS'**
  String get gameToyBox;

  /// No description provided for @gameApples.
  ///
  /// In en, this message translates to:
  /// **'Apples'**
  String get gameApples;

  /// No description provided for @gameBananas.
  ///
  /// In en, this message translates to:
  /// **'Bananas'**
  String get gameBananas;

  /// No description provided for @gameOranges.
  ///
  /// In en, this message translates to:
  /// **'Oranges'**
  String get gameOranges;

  /// No description provided for @gameCrateFor.
  ///
  /// In en, this message translates to:
  /// **'{fruit, select, apples{That crate is for apples!} bananas{That crate is for bananas!} other{That crate is for oranges!}}'**
  String gameCrateFor(String fruit);

  /// No description provided for @gameOrder.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get gameOrder;

  /// No description provided for @gameFind.
  ///
  /// In en, this message translates to:
  /// **'Find'**
  String get gameFind;

  /// No description provided for @gameMatchShapes.
  ///
  /// In en, this message translates to:
  /// **'Match the shapes!'**
  String get gameMatchShapes;

  /// No description provided for @gameMatchSocks.
  ///
  /// In en, this message translates to:
  /// **'Match the socks!'**
  String get gameMatchSocks;

  /// No description provided for @gameFindTwin.
  ///
  /// In en, this message translates to:
  /// **'Find its twin!'**
  String get gameFindTwin;

  /// No description provided for @gameWatchBall.
  ///
  /// In en, this message translates to:
  /// **'Watch the ball!'**
  String get gameWatchBall;

  /// No description provided for @gameKeepWatching.
  ///
  /// In en, this message translates to:
  /// **'Keep watching...'**
  String get gameKeepWatching;

  /// No description provided for @gameWhereBall.
  ///
  /// In en, this message translates to:
  /// **'Where is the ball?'**
  String get gameWhereBall;

  /// No description provided for @gameFoundIt.
  ///
  /// In en, this message translates to:
  /// **'You found it!'**
  String get gameFoundIt;

  /// No description provided for @gameItWasHere.
  ///
  /// In en, this message translates to:
  /// **'It was here!'**
  String get gameItWasHere;

  /// No description provided for @gameGreatPattern.
  ///
  /// In en, this message translates to:
  /// **'Great pattern!'**
  String get gameGreatPattern;

  /// No description provided for @gameWhatNext.
  ///
  /// In en, this message translates to:
  /// **'What comes next?'**
  String get gameWhatNext;

  /// No description provided for @progClean.
  ///
  /// In en, this message translates to:
  /// **'{percent}% clean'**
  String progClean(int percent);

  /// No description provided for @progBalloons.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 balloon} other{{count} balloons}}'**
  String progBalloons(int count);

  /// No description provided for @progBalls.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 ball} other{{count} balls}}'**
  String progBalls(int count);

  /// No description provided for @progTreasures.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 treasure} other{{count} treasures}}'**
  String progTreasures(int count);

  /// No description provided for @progBaskets.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 basket} other{{count} baskets}}'**
  String progBaskets(int count);

  /// No description provided for @progBlooms.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 bloom} other{{count} blooms}}'**
  String progBlooms(int count);

  /// No description provided for @progButterflies.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 butterfly} other{{count} butterflies}}'**
  String progButterflies(int count);

  /// No description provided for @progFireflies.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 firefly} other{{count} fireflies}}'**
  String progFireflies(int count);

  /// No description provided for @progFound.
  ///
  /// In en, this message translates to:
  /// **'{count} found'**
  String progFound(int count);

  /// No description provided for @progMeals.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 meal} other{{count} meals}}'**
  String progMeals(int count);

  /// No description provided for @progChicks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 chick} other{{count} chicks}}'**
  String progChicks(int count);

  /// No description provided for @progFlowers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 flower} other{{count} flowers}}'**
  String progFlowers(int count);

  /// No description provided for @progOrders.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 order} other{{count} orders}}'**
  String progOrders(int count);

  /// No description provided for @progScoops.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 scoop} other{{count} scoops}}'**
  String progScoops(int count);

  /// No description provided for @progGemsFound.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 gem found} other{{count} gems found}}'**
  String progGemsFound(int count);

  /// No description provided for @progPatterns.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 pattern} other{{count} patterns}}'**
  String progPatterns(int count);

  /// No description provided for @progSaved.
  ///
  /// In en, this message translates to:
  /// **'{count} saved'**
  String progSaved(int count);

  /// No description provided for @progLadybugs.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 ladybug} other{{count} ladybugs}}'**
  String progLadybugs(int count);

  /// No description provided for @progCrossed.
  ///
  /// In en, this message translates to:
  /// **'{count} crossed'**
  String progCrossed(int count);

  /// No description provided for @progPearls.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 pearl} other{{count} pearls}}'**
  String progPearls(int count);

  /// No description provided for @progYummyFish.
  ///
  /// In en, this message translates to:
  /// **'{count} yummy fish'**
  String progYummyFish(int count);

  /// No description provided for @progFish.
  ///
  /// In en, this message translates to:
  /// **'{count} fish'**
  String progFish(int count);

  /// No description provided for @progShooed.
  ///
  /// In en, this message translates to:
  /// **'{count} shooed'**
  String progShooed(int count);

  /// No description provided for @progDrops.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 drop} other{{count} drops}}'**
  String progDrops(int count);

  /// No description provided for @progLanded.
  ///
  /// In en, this message translates to:
  /// **'{count} landed'**
  String progLanded(int count);

  /// No description provided for @progShapes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 shape} other{{count} shapes}}'**
  String progShapes(int count);

  /// No description provided for @progPairs.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 pair} other{{count} pairs}}'**
  String progPairs(int count);

  /// No description provided for @progTidied.
  ///
  /// In en, this message translates to:
  /// **'{count} tidied'**
  String progTidied(int count);

  /// No description provided for @progTurtles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 safe turtle} other{{count} safe turtles}}'**
  String progTurtles(int count);

  /// No description provided for @progStars.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 star} other{{count} stars}}'**
  String progStars(int count);

  /// No description provided for @progWakeUps.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 wake-up} other{{count} wake-ups}}'**
  String progWakeUps(int count);

  /// No description provided for @progWatered.
  ///
  /// In en, this message translates to:
  /// **'{count} watered'**
  String progWatered(int count);

  /// No description provided for @gamePondFishName.
  ///
  /// In en, this message translates to:
  /// **'Pond Fish Catch'**
  String get gamePondFishName;

  /// No description provided for @gamePondFishGoal.
  ///
  /// In en, this message translates to:
  /// **'Tap the fish to catch them!'**
  String get gamePondFishGoal;

  /// No description provided for @gamePondFishHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap a swimming fish to pop it into the basket.'**
  String get gamePondFishHowTo;

  /// No description provided for @gameFlowerBasketName.
  ///
  /// In en, this message translates to:
  /// **'Blooming Flower Basket'**
  String get gameFlowerBasketName;

  /// No description provided for @gameFlowerBasketGoal.
  ///
  /// In en, this message translates to:
  /// **'Pick flowers when they bloom!'**
  String get gameFlowerBasketGoal;

  /// No description provided for @gameFlowerBasketHowTo.
  ///
  /// In en, this message translates to:
  /// **'Wait for a bud to open, then tap the flower.'**
  String get gameFlowerBasketHowTo;

  /// No description provided for @gameStarCollectorName.
  ///
  /// In en, this message translates to:
  /// **'Star Collector'**
  String get gameStarCollectorName;

  /// No description provided for @gameStarCollectorGoal.
  ///
  /// In en, this message translates to:
  /// **'Collect twinkling stars!'**
  String get gameStarCollectorGoal;

  /// No description provided for @gameStarCollectorHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the stars. Big golden stars are extra special!'**
  String get gameStarCollectorHowTo;

  /// No description provided for @gamePenguinFeastName.
  ///
  /// In en, this message translates to:
  /// **'Penguin Fish Feast'**
  String get gamePenguinFeastName;

  /// No description provided for @gamePenguinFeastGoal.
  ///
  /// In en, this message translates to:
  /// **'Feed the hungry baby penguin!'**
  String get gamePenguinFeastGoal;

  /// No description provided for @gamePenguinFeastHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap a jumping fish to send it to the penguin.'**
  String get gamePenguinFeastHowTo;

  /// No description provided for @gameFireflyName.
  ///
  /// In en, this message translates to:
  /// **'Firefly Catcher'**
  String get gameFireflyName;

  /// No description provided for @gameFireflyGoal.
  ///
  /// In en, this message translates to:
  /// **'Light up the night garden!'**
  String get gameFireflyGoal;

  /// No description provided for @gameFireflyHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the glowing fireflies before they fly away.'**
  String get gameFireflyHowTo;

  /// No description provided for @gameBeachTreasuresName.
  ///
  /// In en, this message translates to:
  /// **'Sandy Beach Treasures'**
  String get gameBeachTreasuresName;

  /// No description provided for @gameBeachTreasuresGoal.
  ///
  /// In en, this message translates to:
  /// **'Find shells and starfish!'**
  String get gameBeachTreasuresGoal;

  /// No description provided for @gameBeachTreasuresHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the treasures on the sand. Golden shells are extra special!'**
  String get gameBeachTreasuresHowTo;

  /// No description provided for @gameRaindropName.
  ///
  /// In en, this message translates to:
  /// **'Rainbow Raindrop Catch'**
  String get gameRaindropName;

  /// No description provided for @gameRaindropGoal.
  ///
  /// In en, this message translates to:
  /// **'Fill the jar for a thirsty friend!'**
  String get gameRaindropGoal;

  /// No description provided for @gameRaindropHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the falling raindrops to fill up the jar.'**
  String get gameRaindropHowTo;

  /// No description provided for @gameRocketLaunchName.
  ///
  /// In en, this message translates to:
  /// **'Rocket Launch'**
  String get gameRocketLaunchName;

  /// No description provided for @gameRocketLaunchGoal.
  ///
  /// In en, this message translates to:
  /// **'Land rockets on the planet!'**
  String get gameRocketLaunchGoal;

  /// No description provided for @gameRocketLaunchHowTo.
  ///
  /// In en, this message translates to:
  /// **'When the arrow points at the planet, tap to launch!'**
  String get gameRocketLaunchHowTo;

  /// No description provided for @gameBalloonParadeName.
  ///
  /// In en, this message translates to:
  /// **'Balloon Tap Parade'**
  String get gameBalloonParadeName;

  /// No description provided for @gameBalloonParadeGoal.
  ///
  /// In en, this message translates to:
  /// **'Pop the floating balloons!'**
  String get gameBalloonParadeGoal;

  /// No description provided for @gameBalloonParadeHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the balloons before they float away.'**
  String get gameBalloonParadeHowTo;

  /// No description provided for @gameBusyBeeName.
  ///
  /// In en, this message translates to:
  /// **'Busy Bee Garden'**
  String get gameBusyBeeName;

  /// No description provided for @gameBusyBeeGoal.
  ///
  /// In en, this message translates to:
  /// **'Help the bees bloom flowers!'**
  String get gameBusyBeeGoal;

  /// No description provided for @gameBusyBeeHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap a bee when it visits a bud to make the flower bloom.'**
  String get gameBusyBeeHowTo;

  /// No description provided for @gameHatchChickName.
  ///
  /// In en, this message translates to:
  /// **'Hatch-a-Chick'**
  String get gameHatchChickName;

  /// No description provided for @gameHatchChickGoal.
  ///
  /// In en, this message translates to:
  /// **'Help the baby chicks hatch!'**
  String get gameHatchChickGoal;

  /// No description provided for @gameHatchChickHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the wobbly egg a few times to help the chick come out.'**
  String get gameHatchChickHowTo;

  /// No description provided for @gameLadybugName.
  ///
  /// In en, this message translates to:
  /// **'Ladybug Leaf Tap'**
  String get gameLadybugName;

  /// No description provided for @gameLadybugGoal.
  ///
  /// In en, this message translates to:
  /// **'Help ladybugs fly off the leaves!'**
  String get gameLadybugGoal;

  /// No description provided for @gameLadybugHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap a crawling ladybug to help it fly. Golden ones are extra special!'**
  String get gameLadybugHowTo;

  /// No description provided for @gameBasketballName.
  ///
  /// In en, this message translates to:
  /// **'Basketball Hoop Challenge'**
  String get gameBasketballName;

  /// No description provided for @gameBasketballGoal.
  ///
  /// In en, this message translates to:
  /// **'Shoot hoops with the arrow!'**
  String get gameBasketballGoal;

  /// No description provided for @gameBasketballHowTo.
  ///
  /// In en, this message translates to:
  /// **'When the arrow points at a hoop, tap Shoot!'**
  String get gameBasketballHowTo;

  /// No description provided for @gameGemMineName.
  ///
  /// In en, this message translates to:
  /// **'Find the Gem'**
  String get gameGemMineName;

  /// No description provided for @gameGemMineGoal.
  ///
  /// In en, this message translates to:
  /// **'Smash boxes to find the gem!'**
  String get gameGemMineGoal;

  /// No description provided for @gameGemMineHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap boxes with the hammer. The box that matches the sign holds the gem!'**
  String get gameGemMineHowTo;

  /// No description provided for @gameCupShuffleName.
  ///
  /// In en, this message translates to:
  /// **'Cup Shuffle'**
  String get gameCupShuffleName;

  /// No description provided for @gameCupShuffleGoal.
  ///
  /// In en, this message translates to:
  /// **'Find the ball under the cup!'**
  String get gameCupShuffleGoal;

  /// No description provided for @gameCupShuffleHowTo.
  ///
  /// In en, this message translates to:
  /// **'Watch the ball, follow its cup, then tap where it is hiding.'**
  String get gameCupShuffleHowTo;

  /// No description provided for @gamePatternEggsName.
  ///
  /// In en, this message translates to:
  /// **'Pattern Egg Hunt'**
  String get gamePatternEggsName;

  /// No description provided for @gamePatternEggsGoal.
  ///
  /// In en, this message translates to:
  /// **'Find the egg that comes next!'**
  String get gamePatternEggsGoal;

  /// No description provided for @gamePatternEggsHowTo.
  ///
  /// In en, this message translates to:
  /// **'Look at the egg pattern, then tap the egg that comes next.'**
  String get gamePatternEggsHowTo;

  /// No description provided for @gameCleanRoomName.
  ///
  /// In en, this message translates to:
  /// **'Clean My Room'**
  String get gameCleanRoomName;

  /// No description provided for @gameCleanRoomGoal.
  ///
  /// In en, this message translates to:
  /// **'Put toys, books and clothes away!'**
  String get gameCleanRoomGoal;

  /// No description provided for @gameCleanRoomHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap a messy thing to tidy it, or switch to Drag and move it home.'**
  String get gameCleanRoomHowTo;

  /// No description provided for @gameButterflyName.
  ///
  /// In en, this message translates to:
  /// **'Butterfly Catch'**
  String get gameButterflyName;

  /// No description provided for @gameButterflyGoal.
  ///
  /// In en, this message translates to:
  /// **'Guide butterflies to their garden!'**
  String get gameButterflyGoal;

  /// No description provided for @gameButterflyHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap a fluttering butterfly to send it to the garden.'**
  String get gameButterflyHowTo;

  /// No description provided for @gameWakeOwlsName.
  ///
  /// In en, this message translates to:
  /// **'Wake Up, Little Owls'**
  String get gameWakeOwlsName;

  /// No description provided for @gameWakeOwlsGoal.
  ///
  /// In en, this message translates to:
  /// **'Wake the sleepy owls!'**
  String get gameWakeOwlsGoal;

  /// No description provided for @gameWakeOwlsHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap a sleeping owl to wake it up and watch it fly.'**
  String get gameWakeOwlsHowTo;

  /// No description provided for @gameTurtleRescueName.
  ///
  /// In en, this message translates to:
  /// **'Tiny Turtle Rescue'**
  String get gameTurtleRescueName;

  /// No description provided for @gameTurtleRescueGoal.
  ///
  /// In en, this message translates to:
  /// **'Help baby turtles reach the reef!'**
  String get gameTurtleRescueGoal;

  /// No description provided for @gameTurtleRescueHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap a baby turtle and it will swim home to the coral reef.'**
  String get gameTurtleRescueHowTo;

  /// No description provided for @gamePearlDiverName.
  ///
  /// In en, this message translates to:
  /// **'Pearl Diver'**
  String get gamePearlDiverName;

  /// No description provided for @gamePearlDiverGoal.
  ///
  /// In en, this message translates to:
  /// **'Collect pearls from the shells!'**
  String get gamePearlDiverGoal;

  /// No description provided for @gamePearlDiverHowTo.
  ///
  /// In en, this message translates to:
  /// **'When a shell opens and shows its pearl, tap it!'**
  String get gamePearlDiverHowTo;

  /// No description provided for @gameIceCreamName.
  ///
  /// In en, this message translates to:
  /// **'Ice Cream Catch'**
  String get gameIceCreamName;

  /// No description provided for @gameIceCreamGoal.
  ///
  /// In en, this message translates to:
  /// **'Catch the falling scoops!'**
  String get gameIceCreamGoal;

  /// No description provided for @gameIceCreamHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag the cone left and right to catch each scoop.'**
  String get gameIceCreamHowTo;

  /// No description provided for @gameJellyfishName.
  ///
  /// In en, this message translates to:
  /// **'Jellyfish Glow'**
  String get gameJellyfishName;

  /// No description provided for @gameJellyfishGoal.
  ///
  /// In en, this message translates to:
  /// **'Save the baby diver from the jellyfish!'**
  String get gameJellyfishGoal;

  /// No description provided for @gameJellyfishHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag each glowing jellyfish off the screen to light up the sea.'**
  String get gameJellyfishHowTo;

  /// No description provided for @gameBouncyBallsName.
  ///
  /// In en, this message translates to:
  /// **'Bouncy Ball Catch'**
  String get gameBouncyBallsName;

  /// No description provided for @gameBouncyBallsGoal.
  ///
  /// In en, this message translates to:
  /// **'Drag each ball to its bucket!'**
  String get gameBouncyBallsGoal;

  /// No description provided for @gameBouncyBallsHowTo.
  ///
  /// In en, this message translates to:
  /// **'Grab a bouncing ball and drop it in the bucket of the same colour.'**
  String get gameBouncyBallsHowTo;

  /// No description provided for @gameFruitMarketName.
  ///
  /// In en, this message translates to:
  /// **'Fruit Market'**
  String get gameFruitMarketName;

  /// No description provided for @gameFruitMarketGoal.
  ///
  /// In en, this message translates to:
  /// **'Sort fruit into the right crates!'**
  String get gameFruitMarketGoal;

  /// No description provided for @gameFruitMarketHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag each fruit into its crate to fill the order.'**
  String get gameFruitMarketHowTo;

  /// No description provided for @gameTidyUpName.
  ///
  /// In en, this message translates to:
  /// **'Tidy-Up Time'**
  String get gameTidyUpName;

  /// No description provided for @gameTidyUpGoal.
  ///
  /// In en, this message translates to:
  /// **'Put toys, books and clothes away!'**
  String get gameTidyUpGoal;

  /// No description provided for @gameTidyUpHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag each thing to the place with its label.'**
  String get gameTidyUpHowTo;

  /// No description provided for @gameShapeBoxName.
  ///
  /// In en, this message translates to:
  /// **'Shape Box Puzzle'**
  String get gameShapeBoxName;

  /// No description provided for @gameShapeBoxGoal.
  ///
  /// In en, this message translates to:
  /// **'Fit each shape in its hole!'**
  String get gameShapeBoxGoal;

  /// No description provided for @gameShapeBoxHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag circles, squares and triangles into the matching holes.'**
  String get gameShapeBoxHowTo;

  /// No description provided for @gameSockPairsName.
  ///
  /// In en, this message translates to:
  /// **'Sock Pair Match'**
  String get gameSockPairsName;

  /// No description provided for @gameSockPairsGoal.
  ///
  /// In en, this message translates to:
  /// **'Find each sock its twin!'**
  String get gameSockPairsGoal;

  /// No description provided for @gameSockPairsHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag each sock into the drawer with the matching sock.'**
  String get gameSockPairsHowTo;

  /// No description provided for @gameWaterPlantsName.
  ///
  /// In en, this message translates to:
  /// **'Water the Plants'**
  String get gameWaterPlantsName;

  /// No description provided for @gameWaterPlantsGoal.
  ///
  /// In en, this message translates to:
  /// **'Water thirsty plants to make them bloom!'**
  String get gameWaterPlantsGoal;

  /// No description provided for @gameWaterPlantsHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag the watering can over a thirsty plant and hold it there.'**
  String get gameWaterPlantsHowTo;

  /// No description provided for @gameFeedPenguinName.
  ///
  /// In en, this message translates to:
  /// **'Feed the Penguin'**
  String get gameFeedPenguinName;

  /// No description provided for @gameFeedPenguinGoal.
  ///
  /// In en, this message translates to:
  /// **'Give the penguin all the fish it wants!'**
  String get gameFeedPenguinGoal;

  /// No description provided for @gameFeedPenguinHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag fish from the bucket to the hungry penguin.'**
  String get gameFeedPenguinHowTo;

  /// No description provided for @gamePondPathName.
  ///
  /// In en, this message translates to:
  /// **'Build a Pond Path'**
  String get gamePondPathName;

  /// No description provided for @gamePondPathGoal.
  ///
  /// In en, this message translates to:
  /// **'Build stepping stones for the frog!'**
  String get gamePondPathGoal;

  /// No description provided for @gamePondPathHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag each stone into the gap with the same shape.'**
  String get gamePondPathHowTo;

  /// No description provided for @gameSleepingMonsterName.
  ///
  /// In en, this message translates to:
  /// **'Don\'t Wake the Monster'**
  String get gameSleepingMonsterName;

  /// No description provided for @gameSleepingMonsterGoal.
  ///
  /// In en, this message translates to:
  /// **'Shoo the babies before they wake daddy!'**
  String get gameSleepingMonsterGoal;

  /// No description provided for @gameSleepingMonsterHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag or swipe the baby monsters off the screen before they poke the sleepy monster.'**
  String get gameSleepingMonsterHowTo;

  /// No description provided for @filterOthers.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get filterOthers;

  /// No description provided for @moreGamesSoon.
  ///
  /// In en, this message translates to:
  /// **'More games are coming soon!'**
  String get moreGamesSoon;

  /// No description provided for @gameTryAnother.
  ///
  /// In en, this message translates to:
  /// **'Try another spot!'**
  String get gameTryAnother;

  /// No description provided for @gameWrongColor.
  ///
  /// In en, this message translates to:
  /// **'Match the colour!'**
  String get gameWrongColor;

  /// No description provided for @gameColorMatch.
  ///
  /// In en, this message translates to:
  /// **'Colour match!'**
  String get gameColorMatch;

  /// No description provided for @gameRecycle.
  ///
  /// In en, this message translates to:
  /// **'Recycle it!'**
  String get gameRecycle;

  /// No description provided for @gameNotHungry.
  ///
  /// In en, this message translates to:
  /// **'Not my snack!'**
  String get gameNotHungry;

  /// No description provided for @gameSnackTime.
  ///
  /// In en, this message translates to:
  /// **'Snack time!'**
  String get gameSnackTime;

  /// No description provided for @gameTooWarm.
  ///
  /// In en, this message translates to:
  /// **'Too warm for that!'**
  String get gameTooWarm;

  /// No description provided for @gameTooCold.
  ///
  /// In en, this message translates to:
  /// **'Too cold for that!'**
  String get gameTooCold;

  /// No description provided for @gameSummerWinter.
  ///
  /// In en, this message translates to:
  /// **'Summer or winter?'**
  String get gameSummerWinter;

  /// No description provided for @gameSummer.
  ///
  /// In en, this message translates to:
  /// **'Summer'**
  String get gameSummer;

  /// No description provided for @gameWinter.
  ///
  /// In en, this message translates to:
  /// **'Winter'**
  String get gameWinter;

  /// No description provided for @gameThatsNight.
  ///
  /// In en, this message translates to:
  /// **'That\'s for night-time!'**
  String get gameThatsNight;

  /// No description provided for @gameThatsDay.
  ///
  /// In en, this message translates to:
  /// **'That\'s for daytime!'**
  String get gameThatsDay;

  /// No description provided for @gameDayNight.
  ///
  /// In en, this message translates to:
  /// **'Day or night?'**
  String get gameDayNight;

  /// No description provided for @gameParkCars.
  ///
  /// In en, this message translates to:
  /// **'Park the cars!'**
  String get gameParkCars;

  /// No description provided for @gameMailTime.
  ///
  /// In en, this message translates to:
  /// **'Deliver the mail!'**
  String get gameMailTime;

  /// No description provided for @gameTooSmall.
  ///
  /// In en, this message translates to:
  /// **'That one is small!'**
  String get gameTooSmall;

  /// No description provided for @gameTooBig.
  ///
  /// In en, this message translates to:
  /// **'That one is big!'**
  String get gameTooBig;

  /// No description provided for @gameBigSmall.
  ///
  /// In en, this message translates to:
  /// **'Big or small?'**
  String get gameBigSmall;

  /// No description provided for @gameBig.
  ///
  /// In en, this message translates to:
  /// **'BIG'**
  String get gameBig;

  /// No description provided for @gameSmall.
  ///
  /// In en, this message translates to:
  /// **'small'**
  String get gameSmall;

  /// No description provided for @gameFindShadow.
  ///
  /// In en, this message translates to:
  /// **'Find the shadows!'**
  String get gameFindShadow;

  /// No description provided for @gameJigsaw.
  ///
  /// In en, this message translates to:
  /// **'Finish the picture!'**
  String get gameJigsaw;

  /// No description provided for @gameSnowman.
  ///
  /// In en, this message translates to:
  /// **'Build a snowman!'**
  String get gameSnowman;

  /// No description provided for @gameDressBear.
  ///
  /// In en, this message translates to:
  /// **'Dress the bear!'**
  String get gameDressBear;

  /// No description provided for @gamePizza.
  ///
  /// In en, this message translates to:
  /// **'Add the toppings!'**
  String get gamePizza;

  /// No description provided for @gameCake.
  ///
  /// In en, this message translates to:
  /// **'Add the candles!'**
  String get gameCake;

  /// No description provided for @gameGarden.
  ///
  /// In en, this message translates to:
  /// **'Plant the seeds!'**
  String get gameGarden;

  /// No description provided for @gameMemory.
  ///
  /// In en, this message translates to:
  /// **'Find the pairs!'**
  String get gameMemory;

  /// No description provided for @progPopped.
  ///
  /// In en, this message translates to:
  /// **'{count} popped'**
  String progPopped(int count);

  /// No description provided for @progHellos.
  ///
  /// In en, this message translates to:
  /// **'{count} hellos'**
  String progHellos(int count);

  /// No description provided for @progFireworks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 firework} other{{count} fireworks}}'**
  String progFireworks(int count);

  /// No description provided for @progApples.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 apple} other{{count} apples}}'**
  String progApples(int count);

  /// No description provided for @progSnowflakes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 snowflake} other{{count} snowflakes}}'**
  String progSnowflakes(int count);

  /// No description provided for @progPopcorn.
  ///
  /// In en, this message translates to:
  /// **'{count} popcorn'**
  String progPopcorn(int count);

  /// No description provided for @progLeaves.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 leaf} other{{count} leaves}}'**
  String progLeaves(int count);

  /// No description provided for @progKites.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 kite} other{{count} kites}}'**
  String progKites(int count);

  /// No description provided for @progHops.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hop} other{{count} hops}}'**
  String progHops(int count);

  /// No description provided for @progQuacks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 quack} other{{count} quacks}}'**
  String progQuacks(int count);

  /// No description provided for @progSorted.
  ///
  /// In en, this message translates to:
  /// **'{count} sorted'**
  String progSorted(int count);

  /// No description provided for @progSnacks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 snack} other{{count} snacks}}'**
  String progSnacks(int count);

  /// No description provided for @progParked.
  ///
  /// In en, this message translates to:
  /// **'{count} parked'**
  String progParked(int count);

  /// No description provided for @progLetters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 letter} other{{count} letters}}'**
  String progLetters(int count);

  /// No description provided for @progMatched.
  ///
  /// In en, this message translates to:
  /// **'{count} matched'**
  String progMatched(int count);

  /// No description provided for @progPuzzles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 puzzle} other{{count} puzzles}}'**
  String progPuzzles(int count);

  /// No description provided for @progSnowmen.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 snowman} other{{count} snowmen}}'**
  String progSnowmen(int count);

  /// No description provided for @progOutfits.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 outfit} other{{count} outfits}}'**
  String progOutfits(int count);

  /// No description provided for @progPizzas.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 pizza} other{{count} pizzas}}'**
  String progPizzas(int count);

  /// No description provided for @progCakes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 cake} other{{count} cakes}}'**
  String progCakes(int count);

  /// No description provided for @progRight.
  ///
  /// In en, this message translates to:
  /// **'{count} correct'**
  String progRight(int count);

  /// No description provided for @quizFindShape.
  ///
  /// In en, this message translates to:
  /// **'{shape, select, circle{Find the circle!} square{Find the square!} triangle{Find the triangle!} star{Find the star!} heart{Find the heart!} rectangle{Find the rectangle!} oval{Find the oval!} other{Find the diamond!}}'**
  String quizFindShape(String shape);

  /// No description provided for @quizFindColor.
  ///
  /// In en, this message translates to:
  /// **'{color, select, red{Which one is red?} yellow{Which one is yellow?} blue{Which one is blue?} green{Which one is green?} orange{Which one is orange?} purple{Which one is purple?} pink{Which one is pink?} other{Which one is brown?}}'**
  String quizFindColor(String color);

  /// No description provided for @quizFindAnimal.
  ///
  /// In en, this message translates to:
  /// **'{animal, select, cat{Where is the cat?} dog{Where is the dog?} bunny{Where is the bunny?} duck{Where is the duck?} pig{Where is the pig?} cow{Where is the cow?} sheep{Where is the sheep?} fish{Where is the fish?} bee{Where is the bee?} penguin{Where is the penguin?} frog{Where is the frog?} turtle{Where is the turtle?} owl{Where is the owl?} other{Where is the ladybug?}}'**
  String quizFindAnimal(String animal);

  /// No description provided for @quizFindFruit.
  ///
  /// In en, this message translates to:
  /// **'{fruit, select, apple{Find the apple!} banana{Find the banana!} orange{Find the orange!} grapes{Find the grapes!} strawberry{Find the strawberry!} watermelon{Find the watermelon!} pear{Find the pear!} other{Find the cherries!}}'**
  String quizFindFruit(String fruit);

  /// No description provided for @quizFeeling.
  ///
  /// In en, this message translates to:
  /// **'{feeling, select, happy{Who feels happy?} sad{Who feels sad?} surprised{Who is surprised?} sleepy{Who is sleepy?} other{Who is being silly?}}'**
  String quizFeeling(String feeling);

  /// No description provided for @quizFindLetter.
  ///
  /// In en, this message translates to:
  /// **'Find the letter {letter}!'**
  String quizFindLetter(String letter);

  /// No description provided for @quizFindNumber.
  ///
  /// In en, this message translates to:
  /// **'Find number {number}!'**
  String quizFindNumber(int number);

  /// No description provided for @quizHowMany.
  ///
  /// In en, this message translates to:
  /// **'How many?'**
  String get quizHowMany;

  /// No description provided for @quizBiggest.
  ///
  /// In en, this message translates to:
  /// **'Tap the biggest one!'**
  String get quizBiggest;

  /// No description provided for @quizSmallest.
  ///
  /// In en, this message translates to:
  /// **'Tap the smallest one!'**
  String get quizSmallest;

  /// No description provided for @quizOddOne.
  ///
  /// In en, this message translates to:
  /// **'Which one is different?'**
  String get quizOddOne;

  /// No description provided for @quizWhichShadow.
  ///
  /// In en, this message translates to:
  /// **'Which shadow matches?'**
  String get quizWhichShadow;

  /// No description provided for @quizMix.
  ///
  /// In en, this message translates to:
  /// **'What colour do they make?'**
  String get quizMix;

  /// No description provided for @quizMore.
  ///
  /// In en, this message translates to:
  /// **'Which plate has more?'**
  String get quizMore;

  /// No description provided for @quizFewer.
  ///
  /// In en, this message translates to:
  /// **'Which plate has fewer?'**
  String get quizFewer;

  /// No description provided for @quizWhatNext.
  ///
  /// In en, this message translates to:
  /// **'What comes next?'**
  String get quizWhatNext;

  /// No description provided for @gameBubbleBathName.
  ///
  /// In en, this message translates to:
  /// **'Bubble Bath Pop'**
  String get gameBubbleBathName;

  /// No description provided for @gameBubbleBathGoal.
  ///
  /// In en, this message translates to:
  /// **'Pop the bath-time bubbles!'**
  String get gameBubbleBathGoal;

  /// No description provided for @gameBubbleBathHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the bubbles as they float up. Find the duck bubble!'**
  String get gameBubbleBathHowTo;

  /// No description provided for @gamePeekabooName.
  ///
  /// In en, this message translates to:
  /// **'Peekaboo Bunnies'**
  String get gamePeekabooName;

  /// No description provided for @gamePeekabooGoal.
  ///
  /// In en, this message translates to:
  /// **'Say hi to the bunnies!'**
  String get gamePeekabooGoal;

  /// No description provided for @gamePeekabooHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap a bunny when it peeks out of its burrow.'**
  String get gamePeekabooHowTo;

  /// No description provided for @gameFireworksName.
  ///
  /// In en, this message translates to:
  /// **'Firework Night'**
  String get gameFireworksName;

  /// No description provided for @gameFireworksGoal.
  ///
  /// In en, this message translates to:
  /// **'Light up the night sky!'**
  String get gameFireworksGoal;

  /// No description provided for @gameFireworksHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the little rockets to make fireworks.'**
  String get gameFireworksHowTo;

  /// No description provided for @gameOrchardName.
  ///
  /// In en, this message translates to:
  /// **'Apple Picking'**
  String get gameOrchardName;

  /// No description provided for @gameOrchardGoal.
  ///
  /// In en, this message translates to:
  /// **'Fill the basket with apples!'**
  String get gameOrchardGoal;

  /// No description provided for @gameOrchardHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the red apples on the tree to pick them.'**
  String get gameOrchardHowTo;

  /// No description provided for @gameSnowflakeName.
  ///
  /// In en, this message translates to:
  /// **'Snowflake Dance'**
  String get gameSnowflakeName;

  /// No description provided for @gameSnowflakeGoal.
  ///
  /// In en, this message translates to:
  /// **'Catch the dancing snowflakes!'**
  String get gameSnowflakeGoal;

  /// No description provided for @gameSnowflakeHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the snowflakes before they reach the snow.'**
  String get gameSnowflakeHowTo;

  /// No description provided for @gamePopcornName.
  ///
  /// In en, this message translates to:
  /// **'Popcorn Party'**
  String get gamePopcornName;

  /// No description provided for @gamePopcornGoal.
  ///
  /// In en, this message translates to:
  /// **'Catch the jumping popcorn!'**
  String get gamePopcornGoal;

  /// No description provided for @gamePopcornHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the popcorn while it flies out of the pot.'**
  String get gamePopcornHowTo;

  /// No description provided for @gameLeavesName.
  ///
  /// In en, this message translates to:
  /// **'Falling Leaves'**
  String get gameLeavesName;

  /// No description provided for @gameLeavesGoal.
  ///
  /// In en, this message translates to:
  /// **'Catch the autumn leaves!'**
  String get gameLeavesGoal;

  /// No description provided for @gameLeavesHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the leaves as they float down from the tree.'**
  String get gameLeavesHowTo;

  /// No description provided for @gameKitesName.
  ///
  /// In en, this message translates to:
  /// **'Kite Festival'**
  String get gameKitesName;

  /// No description provided for @gameKitesGoal.
  ///
  /// In en, this message translates to:
  /// **'Make the kites dance!'**
  String get gameKitesGoal;

  /// No description provided for @gameKitesHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the kites as the wind carries them past.'**
  String get gameKitesHowTo;

  /// No description provided for @gameSheepName.
  ///
  /// In en, this message translates to:
  /// **'Sheep Hop'**
  String get gameSheepName;

  /// No description provided for @gameSheepGoal.
  ///
  /// In en, this message translates to:
  /// **'Help the sheep jump the fence!'**
  String get gameSheepGoal;

  /// No description provided for @gameSheepHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap a sheep at the fence to make it hop over.'**
  String get gameSheepHowTo;

  /// No description provided for @gameDucksName.
  ///
  /// In en, this message translates to:
  /// **'Rubber Duck River'**
  String get gameDucksName;

  /// No description provided for @gameDucksGoal.
  ///
  /// In en, this message translates to:
  /// **'Say hi to the floating ducks!'**
  String get gameDucksGoal;

  /// No description provided for @gameDucksHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the rubber ducks as they bob down the stream.'**
  String get gameDucksHowTo;

  /// No description provided for @gameCrayonCupsName.
  ///
  /// In en, this message translates to:
  /// **'Crayon Cups'**
  String get gameCrayonCupsName;

  /// No description provided for @gameCrayonCupsGoal.
  ///
  /// In en, this message translates to:
  /// **'Sort the colours into pots!'**
  String get gameCrayonCupsGoal;

  /// No description provided for @gameCrayonCupsHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag each thing to the pot of the same colour.'**
  String get gameCrayonCupsHowTo;

  /// No description provided for @gameRecycleName.
  ///
  /// In en, this message translates to:
  /// **'Recycling Helper'**
  String get gameRecycleName;

  /// No description provided for @gameRecycleGoal.
  ///
  /// In en, this message translates to:
  /// **'Help sort the recycling!'**
  String get gameRecycleGoal;

  /// No description provided for @gameRecycleHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag paper, plastic and glass into the bin with the same picture.'**
  String get gameRecycleHowTo;

  /// No description provided for @gameSnacksName.
  ///
  /// In en, this message translates to:
  /// **'Snack Time'**
  String get gameSnacksName;

  /// No description provided for @gameSnacksGoal.
  ///
  /// In en, this message translates to:
  /// **'Feed every pet its snack!'**
  String get gameSnacksGoal;

  /// No description provided for @gameSnacksHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag each snack to the pet that loves it.'**
  String get gameSnacksHowTo;

  /// No description provided for @gameSeasonsName.
  ///
  /// In en, this message translates to:
  /// **'Summer or Winter'**
  String get gameSeasonsName;

  /// No description provided for @gameSeasonsGoal.
  ///
  /// In en, this message translates to:
  /// **'Sort things for hot and cold days!'**
  String get gameSeasonsGoal;

  /// No description provided for @gameSeasonsHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag each thing to the sunny side or the snowy side.'**
  String get gameSeasonsHowTo;

  /// No description provided for @gameDayNightName.
  ///
  /// In en, this message translates to:
  /// **'Day or Night'**
  String get gameDayNightName;

  /// No description provided for @gameDayNightGoal.
  ///
  /// In en, this message translates to:
  /// **'What belongs in the day or night?'**
  String get gameDayNightGoal;

  /// No description provided for @gameDayNightHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag each picture to the daytime sky or the night sky.'**
  String get gameDayNightHowTo;

  /// No description provided for @gameGarageName.
  ///
  /// In en, this message translates to:
  /// **'Park the Cars'**
  String get gameGarageName;

  /// No description provided for @gameGarageGoal.
  ///
  /// In en, this message translates to:
  /// **'Park every car at home!'**
  String get gameGarageGoal;

  /// No description provided for @gameGarageHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag each car into the garage with the same colour door.'**
  String get gameGarageHowTo;

  /// No description provided for @gameMailName.
  ///
  /// In en, this message translates to:
  /// **'Little Mail Carrier'**
  String get gameMailName;

  /// No description provided for @gameMailGoal.
  ///
  /// In en, this message translates to:
  /// **'Deliver the letters by shape!'**
  String get gameMailGoal;

  /// No description provided for @gameMailHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag each letter to the mailbox with the same shape as its stamp.'**
  String get gameMailHowTo;

  /// No description provided for @gameBigSmallName.
  ///
  /// In en, this message translates to:
  /// **'Big or Small'**
  String get gameBigSmallName;

  /// No description provided for @gameBigSmallGoal.
  ///
  /// In en, this message translates to:
  /// **'Sort the big and little things!'**
  String get gameBigSmallGoal;

  /// No description provided for @gameBigSmallHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag big things to the big box and small things to the small box.'**
  String get gameBigSmallHowTo;

  /// No description provided for @gameShadowName.
  ///
  /// In en, this message translates to:
  /// **'Shadow Match'**
  String get gameShadowName;

  /// No description provided for @gameShadowGoal.
  ///
  /// In en, this message translates to:
  /// **'Match each picture to its shadow!'**
  String get gameShadowGoal;

  /// No description provided for @gameShadowHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag each picture onto the shadow with the same shape.'**
  String get gameShadowHowTo;

  /// No description provided for @gameJigsawName.
  ///
  /// In en, this message translates to:
  /// **'Jigsaw Fun'**
  String get gameJigsawName;

  /// No description provided for @gameJigsawGoal.
  ///
  /// In en, this message translates to:
  /// **'Put the picture back together!'**
  String get gameJigsawGoal;

  /// No description provided for @gameJigsawHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag each puzzle piece to its place in the frame.'**
  String get gameJigsawHowTo;

  /// No description provided for @gameSnowmanName.
  ///
  /// In en, this message translates to:
  /// **'Build a Snowman'**
  String get gameSnowmanName;

  /// No description provided for @gameSnowmanGoal.
  ///
  /// In en, this message translates to:
  /// **'Build a happy snowman!'**
  String get gameSnowmanGoal;

  /// No description provided for @gameSnowmanHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag the snowballs, hat and scarf to their places.'**
  String get gameSnowmanHowTo;

  /// No description provided for @gameDressBearName.
  ///
  /// In en, this message translates to:
  /// **'Dress the Bear'**
  String get gameDressBearName;

  /// No description provided for @gameDressBearGoal.
  ///
  /// In en, this message translates to:
  /// **'Get Teddy ready for a walk!'**
  String get gameDressBearGoal;

  /// No description provided for @gameDressBearHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag the hat, glasses, scarf and boots onto the bear.'**
  String get gameDressBearHowTo;

  /// No description provided for @gamePizzaName.
  ///
  /// In en, this message translates to:
  /// **'Pizza Chef'**
  String get gamePizzaName;

  /// No description provided for @gamePizzaGoal.
  ///
  /// In en, this message translates to:
  /// **'Make a yummy pizza!'**
  String get gamePizzaGoal;

  /// No description provided for @gamePizzaHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag the toppings onto the pizza to fill every spot.'**
  String get gamePizzaHowTo;

  /// No description provided for @gameCakeName.
  ///
  /// In en, this message translates to:
  /// **'Birthday Cake'**
  String get gameCakeName;

  /// No description provided for @gameCakeGoal.
  ///
  /// In en, this message translates to:
  /// **'Decorate the birthday cake!'**
  String get gameCakeGoal;

  /// No description provided for @gameCakeHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag the candles onto the cake to light them.'**
  String get gameCakeHowTo;

  /// No description provided for @gameGardenName.
  ///
  /// In en, this message translates to:
  /// **'Little Gardener'**
  String get gameGardenName;

  /// No description provided for @gameGardenGoal.
  ///
  /// In en, this message translates to:
  /// **'Grow a garden of flowers!'**
  String get gameGardenGoal;

  /// No description provided for @gameGardenHowTo.
  ///
  /// In en, this message translates to:
  /// **'Drag the seed packets into the holes to grow flowers.'**
  String get gameGardenHowTo;

  /// No description provided for @gameShapeFinderName.
  ///
  /// In en, this message translates to:
  /// **'Shape Finder'**
  String get gameShapeFinderName;

  /// No description provided for @gameShapeFinderGoal.
  ///
  /// In en, this message translates to:
  /// **'Learn circles, stars and more!'**
  String get gameShapeFinderGoal;

  /// No description provided for @gameShapeFinderHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the shape you are asked for.'**
  String get gameShapeFinderHowTo;

  /// No description provided for @gameColorFinderName.
  ///
  /// In en, this message translates to:
  /// **'Colour Finder'**
  String get gameColorFinderName;

  /// No description provided for @gameColorFinderGoal.
  ///
  /// In en, this message translates to:
  /// **'Learn the colours!'**
  String get gameColorFinderGoal;

  /// No description provided for @gameColorFinderHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the paint splat of the colour you are asked for.'**
  String get gameColorFinderHowTo;

  /// No description provided for @gameAnimalsName.
  ///
  /// In en, this message translates to:
  /// **'Animal Friends'**
  String get gameAnimalsName;

  /// No description provided for @gameAnimalsGoal.
  ///
  /// In en, this message translates to:
  /// **'Meet the farm and pet animals!'**
  String get gameAnimalsGoal;

  /// No description provided for @gameAnimalsHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the animal you are asked to find.'**
  String get gameAnimalsHowTo;

  /// No description provided for @gameCountName.
  ///
  /// In en, this message translates to:
  /// **'Count with Me'**
  String get gameCountName;

  /// No description provided for @gameCountGoal.
  ///
  /// In en, this message translates to:
  /// **'Count from 1 to 9!'**
  String get gameCountGoal;

  /// No description provided for @gameCountHowTo.
  ///
  /// In en, this message translates to:
  /// **'Count the fruit, then tap the right number.'**
  String get gameCountHowTo;

  /// No description provided for @gameSizesName.
  ///
  /// In en, this message translates to:
  /// **'Biggest and Smallest'**
  String get gameSizesName;

  /// No description provided for @gameSizesGoal.
  ///
  /// In en, this message translates to:
  /// **'Spot big and small!'**
  String get gameSizesGoal;

  /// No description provided for @gameSizesHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the biggest or the smallest one, as asked.'**
  String get gameSizesHowTo;

  /// No description provided for @gameOddOneName.
  ///
  /// In en, this message translates to:
  /// **'Odd One Out'**
  String get gameOddOneName;

  /// No description provided for @gameOddOneGoal.
  ///
  /// In en, this message translates to:
  /// **'Find the one that is different!'**
  String get gameOddOneGoal;

  /// No description provided for @gameOddOneHowTo.
  ///
  /// In en, this message translates to:
  /// **'Look at all the cards and tap the one that does not match.'**
  String get gameOddOneHowTo;

  /// No description provided for @gameMemoryName.
  ///
  /// In en, this message translates to:
  /// **'Memory Match'**
  String get gameMemoryName;

  /// No description provided for @gameMemoryGoal.
  ///
  /// In en, this message translates to:
  /// **'Find the matching animal pairs!'**
  String get gameMemoryGoal;

  /// No description provided for @gameMemoryHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap two cards to flip them. Find all the pairs!'**
  String get gameMemoryHowTo;

  /// No description provided for @gameLettersName.
  ///
  /// In en, this message translates to:
  /// **'Letter Hunt'**
  String get gameLettersName;

  /// No description provided for @gameLettersGoal.
  ///
  /// In en, this message translates to:
  /// **'Learn the ABC!'**
  String get gameLettersGoal;

  /// No description provided for @gameLettersHowTo.
  ///
  /// In en, this message translates to:
  /// **'Find the block with the same letter as the big one.'**
  String get gameLettersHowTo;

  /// No description provided for @gameNumbersName.
  ///
  /// In en, this message translates to:
  /// **'Number Hunt'**
  String get gameNumbersName;

  /// No description provided for @gameNumbersGoal.
  ///
  /// In en, this message translates to:
  /// **'Learn the numbers!'**
  String get gameNumbersGoal;

  /// No description provided for @gameNumbersHowTo.
  ///
  /// In en, this message translates to:
  /// **'Count the dots and tap the block with that number.'**
  String get gameNumbersHowTo;

  /// No description provided for @gameWhoseShadowName.
  ///
  /// In en, this message translates to:
  /// **'Whose Shadow?'**
  String get gameWhoseShadowName;

  /// No description provided for @gameWhoseShadowGoal.
  ///
  /// In en, this message translates to:
  /// **'Which shadow belongs to who?'**
  String get gameWhoseShadowGoal;

  /// No description provided for @gameWhoseShadowHowTo.
  ///
  /// In en, this message translates to:
  /// **'Look at the animal and tap its shadow.'**
  String get gameWhoseShadowHowTo;

  /// No description provided for @gameColorMixName.
  ///
  /// In en, this message translates to:
  /// **'Colour Mixing'**
  String get gameColorMixName;

  /// No description provided for @gameColorMixGoal.
  ///
  /// In en, this message translates to:
  /// **'See what colours make!'**
  String get gameColorMixGoal;

  /// No description provided for @gameColorMixHowTo.
  ///
  /// In en, this message translates to:
  /// **'Two paints mix together. Tap the colour they make.'**
  String get gameColorMixHowTo;

  /// No description provided for @gameFeelingsName.
  ///
  /// In en, this message translates to:
  /// **'Feelings Faces'**
  String get gameFeelingsName;

  /// No description provided for @gameFeelingsGoal.
  ///
  /// In en, this message translates to:
  /// **'Learn happy, sad and more!'**
  String get gameFeelingsGoal;

  /// No description provided for @gameFeelingsHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the face that shows the feeling you are asked for.'**
  String get gameFeelingsHowTo;

  /// No description provided for @gameMoreLessName.
  ///
  /// In en, this message translates to:
  /// **'More or Less'**
  String get gameMoreLessName;

  /// No description provided for @gameMoreLessGoal.
  ///
  /// In en, this message translates to:
  /// **'Which has more? Which has fewer?'**
  String get gameMoreLessGoal;

  /// No description provided for @gameMoreLessHowTo.
  ///
  /// In en, this message translates to:
  /// **'Look at both plates and tap the one you are asked for.'**
  String get gameMoreLessHowTo;

  /// No description provided for @gameFruitsName.
  ///
  /// In en, this message translates to:
  /// **'Yummy Fruits'**
  String get gameFruitsName;

  /// No description provided for @gameFruitsGoal.
  ///
  /// In en, this message translates to:
  /// **'Learn the names of fruits!'**
  String get gameFruitsGoal;

  /// No description provided for @gameFruitsHowTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the fruit you are asked to find.'**
  String get gameFruitsHowTo;

  /// No description provided for @gameWhatNextName.
  ///
  /// In en, this message translates to:
  /// **'What Comes Next?'**
  String get gameWhatNextName;

  /// No description provided for @gameWhatNextGoal.
  ///
  /// In en, this message translates to:
  /// **'Finish the pattern!'**
  String get gameWhatNextGoal;

  /// No description provided for @gameWhatNextHowTo.
  ///
  /// In en, this message translates to:
  /// **'Look at the pattern and tap the shape that comes next.'**
  String get gameWhatNextHowTo;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'es', 'fr', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
