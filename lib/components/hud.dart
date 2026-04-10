// lib/components/hud.dart
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../ant_hunter_game.dart';
import '../constants.dart';

class Hud extends PositionComponent with HasGameReference<AntHunterGame> {
  late TextComponent scoreText;
  late TextComponent healthText;
  late TextComponent redCountText;
  late TextComponent blackCountText;
  
  late RectangleComponent heatBar;
  late RectangleComponent angerBar;

@override
  Future<void> onLoad() async {
    // --- TOP LEFT: Ant Counts ---
    redCountText = TextComponent(
      text: 'Red: 0', 
      position: Vector2(20, 40), 
      textRenderer: TextPaint(style: const TextStyle(fontFamily: 'SairaStencil', color: Colors.redAccent, fontSize: 20))
    );
    add(redCountText);
    
    blackCountText = TextComponent(
      text: 'Black: 0', 
      position: Vector2(20, 65), 
      textRenderer: TextPaint(style: const TextStyle(fontFamily: 'SairaStencil', color: Color.fromARGB(255, 20, 12, 12), fontSize: 20))
    );
    add(blackCountText);

    // --- TOP RIGHT: Score, Health, and Bars ---
    final rightEdgeX = game.size.x - 20;

    // 1. SCORE
    scoreText = TextComponent(
      text: 'SCORE: 0', 
      position: Vector2(rightEdgeX, 80), 
      anchor: Anchor.topRight,
      textRenderer: TextPaint(style: const TextStyle(fontFamily: 'SairaStencil', fontSize: 28, color: Color.fromARGB(255, 254, 117, 4), fontWeight: FontWeight.bold))
    );
    add(scoreText);

    // 2. HEALTH (Pushed safely below Score)
    healthText = TextComponent(
      text: 'Health: 100', 
      position: Vector2(rightEdgeX, 115), 
      anchor: Anchor.topRight,
      textRenderer: TextPaint(style: const TextStyle(fontFamily: 'SairaStencil', fontSize: 22, color: Colors.green))
    );
    add(healthText);

    // 3. HEAT BAR (Perfectly center-aligned horizontally)
    double heatY = 160; 
    add(TextComponent(
      text: 'HEAT', 
      position: Vector2(rightEdgeX - 110, heatY), 
      anchor: Anchor.centerRight, // Center anchors ensure perfect alignment
      textRenderer: TextPaint(style: const TextStyle(fontFamily: 'SairaStencil', fontSize: 16, color: Color.fromARGB(255, 25, 23, 23)))
    ));
    add(RectangleComponent(position: Vector2(rightEdgeX, heatY), anchor: Anchor.centerRight, size: Vector2(100, 10), paint: Paint()..color = Colors.white24));
    heatBar = RectangleComponent(position: Vector2(rightEdgeX, heatY), anchor: Anchor.centerRight, size: Vector2(0, 10), paint: Paint()..color = Colors.orange);
    add(heatBar);

    // 4. ANGER BAR (Perfectly center-aligned horizontally)
    double angerY = 185; 
    add(TextComponent(
      text: 'ANGER', 
      position: Vector2(rightEdgeX - 110, angerY), 
      anchor: Anchor.centerRight, 
      textRenderer: TextPaint(style: const TextStyle(fontFamily: 'SairaStencil', fontSize: 16, color: Color.fromARGB(255, 24, 21, 21)))
    ));
    add(RectangleComponent(position: Vector2(rightEdgeX, angerY), anchor: Anchor.centerRight, size: Vector2(100, 10), paint: Paint()..color = Colors.white24));
    angerBar = RectangleComponent(position: Vector2(rightEdgeX, angerY), anchor: Anchor.centerRight, size: Vector2(0, 10), paint: Paint()..color = Colors.purple);
    add(angerBar);
  }
  @override
  void update(double dt) {
    super.update(dt);
    
    // Update texts with the live game data
    scoreText.text = 'SCORE: ${game.score}';
    healthText.text = 'Health: ${game.health}';
    redCountText.text = 'Red: ${game.redAntsEaten}';
    blackCountText.text = 'Black: ${game.blackAntsEaten}';
    
    // Update bar sizes dynamically
    heatBar.size.x = (game.heat / GameSettings.maxHeat) * 100;
    angerBar.size.x = (game.anger / GameSettings.maxAnger) * 100;
  }
}