// lib/components/bird.dart
import 'dart:math';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import '../ant_hunter_game.dart';
import '../constants.dart';

class Bird extends SpriteComponent with HasGameRef<AntHunterGame>, CollisionCallbacks {
  final Map<int, Sprite> _birdSprites = {};
  int _lastSpriteIndex = 1; 
  late final JoystickComponent _joystick;

  // NEW: Let the game know if the bird is moving DOWN (Y axis is positive downward)
  bool get isMovingDown => _joystick.relativeDelta.y > 0.3; 

  Bird({required JoystickComponent joystick}) 
      : _joystick = joystick,
        super(size: Vector2.all(80), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    for (int i = 1; i <= 8; i++) {
      _birdSprites[i] = await gameRef.loadSprite('bird$i.png');
    }
    sprite = _birdSprites[1];
    position = gameRef.size / 2;
    priority = 1; 
    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (_joystick.relativeDelta.isZero()) return;

    final delta = _joystick.relativeDelta;
    
    // NEW: Apply Speed multiplier if Heat Mode is active
    double currentSpeed = gameRef.isHeatMode ? GameSettings.birdSpeed * 2.5 : GameSettings.birdSpeed;
    position += delta * currentSpeed * dt;

    final halfSize = size / 2; 
    position.clamp(
      halfSize,                  // Minimum X and Y (Top-Left corner)
      game.size - halfSize,      // Maximum X and Y (Bottom-Right corner)
    );

    final angle = atan2(delta.y, delta.x);
    double degrees = angle * (180 / pi);
    if (degrees < 0) degrees += 360;

    int finalIndex;
    if (degrees >= 337.5 || degrees < 22.5) finalIndex = 3; 
    else if (degrees >= 22.5 && degrees < 67.5) finalIndex = 4; 
    else if (degrees >= 67.5 && degrees < 112.5) finalIndex = 5; 
    else if (degrees >= 112.5 && degrees < 157.5) finalIndex = 6; 
    else if (degrees >= 157.5 && degrees < 202.5) finalIndex = 7; 
    else if (degrees >= 202.5 && degrees < 247.5) finalIndex = 8; 
    else if (degrees >= 247.5 && degrees < 292.5) finalIndex = 1; 
    else if (degrees >= 292.5 && degrees < 337.5) finalIndex = 2; 
    else finalIndex = 1; 

    if (finalIndex != _lastSpriteIndex) {
      sprite = _birdSprites[finalIndex];
      _lastSpriteIndex = finalIndex;
    }
  }
}