// lib/components/background.dart
import 'package:flame/components.dart';
import '../ant_hunter_game.dart';

class GameBackground extends SpriteComponent with HasGameRef<AntHunterGame> {
  @override
  Future<void> onLoad() async {
    // Load the background asset confirmed via image_17.png (generic grid)
    sprite = await gameRef.loadSprite('background.png');
    // Ensure the background scales to fill the entire game area
    size = gameRef.size;
    // Set a negative priority so it renders behind everything else
    priority = -10;
  }
}