import 'dart:ui';

/// Pond-scene colours measured from the reference illustration ("Hand-Drawn
/// Tap and Drag Games Screen"): each fill is the average crayon colour of that
/// area and each *Shade is its darker pencil strokes. Shared by the home
/// screen, the title sign and the pond backdrop.
abstract final class PondColors {
  static const water = Color(0xFF6BD7FC);
  static const waterShade = Color(0xFF5AD2FB);
  static const grass = Color(0xFF8BEE37);
  static const grassShade = Color(0xFF5FE00F);
  static const bushGreen = Color(0xFF7EE849);
  static const bushShade = Color(0xFF41CD12);
  static const treeGreen = Color(0xFFA2EF3E);
  static const treeShade = Color(0xFF78E710);
  static const leafGreen = Color(0xFF72DC46);
  static const leafShade = Color(0xFF26A42B);
  static const padGreen = Color(0xFF8CE53B);
  static const padShade = Color(0xFF4DC60E);
  static const brown = Color(0xFFEEA853);
  static const brownShade = Color(0xFFD37018);
  static const signWood = Color(0xFFF4B95E);
  static const signShade = Color(0xFFE78D26);
  static const wood = Color(0xFFEEB96E);
  static const woodShade = Color(0xFFCE8834);
  static const rope = Color(0xFFDEB763);
  static const ropeShade = Color(0xFFA37730);
  static const rockGrey = Color(0xFFB1BCCE);
  static const cattailBrown = Color(0xFFDDA962);
  static const cattailShade = Color(0xFFCA7016);
  static const dash = Color(0xFFFC890A);
  static const rayGold = Color(0xFFFCB54A);
  static const titlePink = Color(0xFFFA86AA);
  static const titleBlue = Color(0xFF3AC1FB);
  static const titleGreen = Color(0xFF75F156);
  static const titleYellow = Color(0xFFFBE21C);
  static const playYellow = Color(0xFFFDE335);
  static const rewardsPink = Color(0xFFFDB7DE);
  static const sun = Color(0xFFFCE829);
  static const sunShade = Color(0xFFF7D93B);
  static const lilyLight = Color(0xFFFBBCE0);
  static const lily = Color(0xFFEBA7CA);
  static const lilyShade = Color(0xFFE36AAF);
  static const cloudShade = Color(0xFFB5ECFC);
  static const gridLine = Color(0xFFD7F2FD);
  static const gearBlue = Color(0xFF2E4CA4);
  static const ribbonRed = Color(0xFFF74C5A);
  // Small accents (controller buttons, cheeks) from the shared palette.
  static const orange = Color(0xFFDD8C45);
  static const coral = ribbonRed;
  static const yellow = playYellow;
  static const gold = Color(0xFFF7D93B);
  static const mint = Color(0xFF62B27D);
  static const blue = Color(0xFF4881E1);
  static const pink = lily;
  static const leafInk = leafShade;
}
