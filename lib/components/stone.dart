// lib/components/stone.dart
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../ant_hunter_game.dart';
import 'bird.dart';

class Stone extends CircleComponent with HasGameRef<AntHunterGame>, CollisionCallbacks {
  final Vector2 direction;
  final double speed = 250.0;

  Stone({required Vector2 position, required Vector2 targetPosition}) 
      : direction = (targetPosition - position).normalized(),
        super(radius: 8, position: position, anchor: Anchor.center, paint: Paint()..color = Colors.grey.shade800);

  @override
  Future<void> onLoad() async {
    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    position += direction * speed * dt;

    // Remove if it goes off screen
    if (position.y > gameRef.size.y || position.x < 0 || position.x > gameRef.size.x || position.y < 0) {
      removeFromParent();
    }
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    if (other is Bird) {
      gameRef.takeDamage(10); // Stone hits bird
      removeFromParent();
    }
    super.onCollisionStart(intersectionPoints, other);
  }
}