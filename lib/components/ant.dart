// lib/components/ant.dart
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'bird.dart';
import 'stone.dart';
import '../ant_hunter_game.dart';
import '../constants.dart';

// FIXED 1: Changed HasGameRef to HasGameReference
class Ant extends SpriteComponent with HasGameReference<AntHunterGame>, CollisionCallbacks {
  final bool isRed;
  double _throwTimer = 0; 

  Ant({required this.isRed, required Vector2 initialPosition}) 
      : super(position: initialPosition, size: Vector2.all(40), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    // FIXED 2: Replaced 'gameRef' with 'game'
    sprite = await game.loadSprite(isRed ? 'ant_red.png' : 'ant_black.png');
    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    
    // Use 'game' instead of 'gameRef'
    double currentSpeed = game.isHeatMode ? GameSettings.antSpeed / 1.5 : GameSettings.antSpeed;
    position.y += currentSpeed * dt; 

    // FIXED 3: Added a null check (game.bird != null) before throwing a stone
    if (!isRed && game.anger >= GameSettings.maxAnger) {
      _throwTimer += dt;
      if (_throwTimer > 2.0 && game.bird != null) {
        // Use the ! operator to guarantee the bird exists here
        game.add(Stone(position: position.clone(), targetPosition: game.bird!.position.clone()));
        _throwTimer = 0;
      }
    }

    if (position.y > game.size.y + 50) removeFromParent();
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    if (other is Bird) {
      if (isRed) {
        if (other.isMovingDown && this.position.y < other.position.y) {
          game.takeDamage(5);
        } else {
          game.score += 3;
          game.redAntsEaten++; 
          game.addHeat(1);
        }
      } else {
        game.score -= 2;
        game.blackAntsEaten++; 
        game.addAnger(1);
        game.flashRed();
      }
      removeFromParent();
    }
    super.onCollisionStart(intersectionPoints, other);
  }
}