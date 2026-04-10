// lib/ant_hunter_game.dart
import 'dart:math';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/components.dart'; 
import 'package:flutter/material.dart' hide Image; 
import 'components/bird.dart';
import 'components/ant.dart';
import 'components/background.dart';
import 'components/stone.dart'; 
import 'components/hud.dart';
import 'constants.dart';

class AntHunterGame extends FlameGame with HasCollisionDetection {
  Bird? bird;
  JoystickComponent? joystick;
  RectangleComponent? redFlash; 

  // Current Game Stats
  int score = 0;
  int health = GameSettings.maxHealth;
  int heat = 0;
  int anger = 0;
  int redAntsEaten = 0;
  int blackAntsEaten = 0;

  // ALL-TIME Stats (Lifetime)
  int allTimeHighScore = 0;
  int allTimeRedAnts = 0;
  int allTimeBlackAnts = 0;

  bool isHeatMode = false;
  double _heatTimer = 0;
  double _spawnTimer = 0;
  bool isPlaying = false; 

  @override
  Future<void> onLoad() async {
    // 1. Pause the game engine immediately. We only want UI right now.
    pauseEngine(); 
    
    // 2. Show the pure Start Screen image
    overlays.add('StartScreen');

    // 3. Wait exactly 2 seconds, then show the Main Menu buttons
    Future.delayed(const Duration(seconds: 2), () {
      overlays.remove('StartScreen');
      overlays.add('MainMenu');
    });
  }

  @override
  void update(double dt) {
    if (!isPlaying) return;
    super.update(dt);

    if (isHeatMode) {
      _heatTimer += dt;
      if (_heatTimer >= 5.0) {
        isHeatMode = false;
        heat = 0; 
        _heatTimer = 0;
      }
    }

    if (redFlash != null && redFlash!.paint.color.opacity > 0) {
      double newOpacity = redFlash!.paint.color.opacity - (dt * 2);
      redFlash!.paint.color = Colors.red.withOpacity(newOpacity.clamp(0.0, 1.0));
    }

    _spawnTimer += dt;
    if (_spawnTimer > GameSettings.antSpawnInterval) {
      _spawnAnt();
      _spawnTimer = 0;
    }
  }

  void startNewGame() {
    overlays.remove('MainMenu');
    overlays.remove('GameOver');
    overlays.remove('PauseMenu');
    
    resetGameVariables();
    clearPlayingComponents();
    addPlayingComponents();
    
    overlays.add('PauseButton'); 
    resumeEngine(); // Fire up the game loop
    isPlaying = true;
  }

  void addPlayingComponents() {
    add(GameBackground());

    joystick = JoystickComponent(
      anchor: Anchor.bottomLeft,
      position: Vector2(100, size.y - 100),
      background: CircleComponent(radius: 60, paint: Paint()..color = Colors.white24),
      knob: CircleComponent(radius: 30, paint: Paint()..color = Colors.white54),
    );
    add(joystick!); 
    
    bird = Bird(joystick: joystick!);
    add(bird!);

    add(Hud());

    redFlash = RectangleComponent(
      size: size,
      paint: Paint()..color = Colors.red.withOpacity(0.0), 
    );
    add(redFlash!);
  }

  void clearPlayingComponents() {
    children.whereType<Ant>().forEach((ant) => ant.removeFromParent());
    children.whereType<Stone>().forEach((stone) => stone.removeFromParent());
    children.whereType<Hud>().forEach((hud) => hud.removeFromParent());
    children.whereType<GameBackground>().forEach((bg) => bg.removeFromParent());
    
    bird?.removeFromParent();
    joystick?.removeFromParent();
    redFlash?.removeFromParent();
    
    bird = null;
    joystick = null;
    redFlash = null;
    
    overlays.remove('PauseButton');
  }

  void resetGameVariables() {
    score = 0;
    health = GameSettings.maxHealth;
    heat = 0;
    anger = 0;
    redAntsEaten = 0;
    blackAntsEaten = 0;
    isHeatMode = false;
  }

  void pauseGame() {
    if (!isPlaying) return;
    isPlaying = false;
    pauseEngine(); 
    overlays.remove('PauseButton');
    overlays.add('PauseMenu'); 
  }

  void resumeGame() {
    if (bird == null) {
      startNewGame();
      return;
    }
    overlays.remove('MainMenu');
    overlays.remove('PauseMenu'); 
    overlays.add('PauseButton'); 
    resumeEngine(); 
    isPlaying = true;
  }

  void onGameOver() {
    // Update Lifetime Stats
    if (score > allTimeHighScore) allTimeHighScore = score;
    allTimeRedAnts += redAntsEaten;
    allTimeBlackAnts += blackAntsEaten;

    isPlaying = false; 
    pauseEngine();
    overlays.remove('PauseButton'); 
    overlays.add('GameOver');
  }

  void addHeat(int amount) {
    if (isHeatMode) return; 
    heat += amount;
    if (heat >= GameSettings.maxHeat) {
      isHeatMode = true;
    }
  }

  void addAnger(int amount) {
    anger += amount;
    if (anger > GameSettings.maxAnger) anger = GameSettings.maxAnger;
  }

  void takeDamage(int amount) {
    health -= amount;
    flashRed();
    if (health <= 0) {
      health = 0;
      onGameOver(); 
    }
  }

  void flashRed() {
    redFlash?.paint.color = Colors.red.withOpacity(0.5);
  }

  void _spawnAnt() {
    final random = Random();
    final isRed = random.nextBool();
    final posX = random.nextDouble() * (size.x - 40); 
    
    add(Ant(
      isRed: isRed, 
      initialPosition: Vector2(posX, -50),
    ));
  }
}