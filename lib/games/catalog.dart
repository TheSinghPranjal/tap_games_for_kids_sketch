import '../core/engine/game_definition.dart';
import 'animal_friends.dart';
import 'animal_snacks.dart';
import 'apple_orchard.dart';
import 'autumn_leaves.dart';
import 'balloon_parade.dart';
import 'basketball.dart';
import 'beach_treasures.dart';
import 'big_small.dart';
import 'biggest_smallest.dart';
import 'birthday_cake.dart';
import 'bouncy_balls.dart';
import 'bubble_bath.dart';
import 'build_snowman.dart';
import 'busy_bee.dart';
import 'butterfly_catch.dart';
import 'car_garage.dart';
import 'clean_room.dart';
import 'color_finder.dart';
import 'color_mixing.dart';
import 'count_with_me.dart';
import 'crayon_cups.dart';
import 'cup_shuffle.dart';
import 'day_night.dart';
import 'dress_bear.dart';
import 'duck_stream.dart';
import 'feed_penguin.dart';
import 'feelings_faces.dart';
import 'firefly_catcher.dart';
import 'firework_night.dart';
import 'flower_basket.dart';
import 'fruit_market.dart';
import 'gem_mine.dart';
import 'hatch_chick.dart';
import 'ice_cream_catch.dart';
import 'jellyfish_glow.dart';
import 'jigsaw_fun.dart';
import 'kite_festival.dart';
import 'ladybug_leaf.dart';
import 'letter_hunt.dart';
import 'little_gardener.dart';
import 'mail_sort.dart';
import 'memory_match.dart';
import 'more_or_less.dart';
import 'number_hunt.dart';
import 'odd_one_out.dart';
import 'pattern_eggs.dart';
import 'pearl_diver.dart';
import 'peekaboo_bunnies.dart';
import 'penguin_feast.dart';
import 'pizza_chef.dart';
import 'pond_fish.dart';
import 'pond_path.dart';
import 'popcorn_party.dart';
import 'raindrop_catch.dart';
import 'recycle_sort.dart';
import 'rocket_launch.dart';
import 'shadow_match.dart';
import 'shape_box.dart';
import 'shape_finder.dart';
import 'sheep_hop.dart';
import 'sleeping_monster.dart';
import 'snowflake_dance.dart';
import 'sock_pairs.dart';
import 'star_collector.dart';
import 'summer_winter.dart';
import 'tidy_up.dart';
import 'turtle_rescue.dart';
import 'wake_owls.dart';
import 'water_plants.dart';
import 'what_comes_next.dart';
import 'whose_shadow.dart';
import 'yummy_fruits.dart';

/// Every game in the hub, in display order within each tab (see
/// [GameDefinition.category]). New games only need a GameDefinition here;
/// the lifecycle and gem economy come for free.
final allGames = <GameDefinition>[
  pondFishGame,
  flowerBasketGame,
  starCollectorGame,
  penguinFeastGame,
  fireflyGame,
  beachTreasuresGame,
  raindropGame,
  rocketLaunchGame,
  balloonParadeGame,
  busyBeeGame,
  hatchChickGame,
  ladybugGame,
  basketballGame,
  gemMineGame,
  cupShuffleGame,
  patternEggGame,
  cleanRoomGame,
  butterflyGame,
  wakeOwlsGame,
  turtleRescueGame,
  pearlDiverGame,
  iceCreamCatchGame,
  jellyfishGlowGame,
  bouncyBallGame,
  fruitMarketGame,
  tidyUpGame,
  shapeBoxGame,
  sockPairGame,
  waterPlantsGame,
  feedPenguinGame,
  pondPathGame,
  sleepingMonsterGame,
  // Tap games added in v1.1.
  bubbleBathGame,
  peekabooBunniesGame,
  fireworkNightGame,
  appleOrchardGame,
  snowflakeDanceGame,
  popcornPartyGame,
  autumnLeavesGame,
  kiteFestivalGame,
  sheepHopGame,
  duckStreamGame,
  // Drag games added in v1.1.
  crayonCupsGame,
  recycleSortGame,
  animalSnacksGame,
  summerWinterGame,
  dayNightGame,
  carGarageGame,
  mailSortGame,
  bigSmallGame,
  shadowMatchGame,
  jigsawGame,
  buildSnowmanGame,
  dressBearGame,
  pizzaChefGame,
  birthdayCakeGame,
  littleGardenerGame,
  // Learning games for the Others tab.
  shapeFinderGame,
  colorFinderGame,
  animalFriendsGame,
  countWithMeGame,
  biggestSmallestGame,
  oddOneOutGame,
  memoryMatchGame,
  letterHuntGame,
  numberHuntGame,
  whoseShadowGame,
  colorMixingGame,
  feelingsFacesGame,
  moreOrLessGame,
  yummyFruitsGame,
  whatComesNextGame,
];

void registerAllGames(GameRegistry registry) {
  for (final g in allGames) {
    registry.register(g);
  }
}
