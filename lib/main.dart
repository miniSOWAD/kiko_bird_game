// lib/main.dart
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; 
import 'ant_hunter_game.dart';

void main() {
  final game = AntHunterGame();
  
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false, // Hides the annoying "DEBUG" banner
      theme: ThemeData(
        fontFamily: 'SairaStencil', 
      ), 
      home: Scaffold(
        body: GameWidget(
          game: game,
          overlayBuilderMap: {
            'StartScreen': (context, AntHunterGame game) => _buildStartScreen(),
            'MainMenu': (context, AntHunterGame game) => _buildMainMenuOverlay(context, game),
            'GameOver': (context, AntHunterGame game) => _buildGameOverOverlay(context, game),
            'PauseMenu': (context, AntHunterGame game) => _buildPauseMenuOverlay(context, game),
            'PauseButton': (context, AntHunterGame game) => _buildPauseButtonOverlay(context, game),
          },
        ),
      ),
    ),
  );
}

// 1. The pure start screen with NO buttons
Widget _buildStartScreen() {
  return Container(
    decoration: const BoxDecoration(
      image: DecorationImage(
        image: AssetImage('assets/images/KIKO.png'),
        fit: BoxFit.fill, // Ensures it fills the screen perfectly
      ),
    ),
  );
}

// 2. The Main Menu (Same background, but adds buttons)
Widget _buildMainMenuOverlay(BuildContext context, AntHunterGame game) {
  final buttonStyle = ElevatedButton.styleFrom(
    foregroundColor: Colors.white,
    backgroundColor: Colors.teal.shade700,
    textStyle: const TextStyle(fontFamily: 'SairaStencil', fontSize: 20, fontWeight: FontWeight.bold),
    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 12),
  );

  return Container(
    decoration: const BoxDecoration(
      image: DecorationImage(
        image: AssetImage('assets/images/KIKO.png'),
        fit: BoxFit.fill,
      ),
    ),
    child: SafeArea(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end, // Push buttons to the bottom
          children: [
            ElevatedButton(onPressed: () => game.resumeGame(), style: buttonStyle, child: const Text('Resume')),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: () => game.startNewGame(), style: buttonStyle, child: const Text('New Game')),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: () => _showScoreBoardDialog(context, game), style: buttonStyle, child: const Text('Scoreboard')),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: () => _showHelpDialog(context), style: buttonStyle, child: const Text('Help (Rules)')),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => SystemNavigator.pop(), // Natively exits Android app
              style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent.shade700, foregroundColor: Colors.white),
              child: const Text('Exit Game'),
            ),
            const SizedBox(height: 30), // Padding from bottom edge
          ],
        ),
      ),
    ),
  );
}

// 3. Pause Menu
Widget _buildPauseMenuOverlay(BuildContext context, AntHunterGame game) {
  final buttonStyle = ElevatedButton.styleFrom(
    foregroundColor: Colors.white, backgroundColor: Colors.blueGrey.shade700,
    textStyle: const TextStyle(fontFamily: 'SairaStencil', fontSize: 20, fontWeight: FontWeight.bold),
    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
  );

  return Container(
    color: Colors.black.withOpacity(0.8), 
    child: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('PAUSED', style: TextStyle(color: Colors.amber, fontSize: 50, fontWeight: FontWeight.bold)),
          const SizedBox(height: 30),
          ElevatedButton(onPressed: () => game.resumeGame(), style: ElevatedButton.styleFrom(backgroundColor: Colors.teal.shade600, foregroundColor: Colors.white), child: const Text('Resume')),
          const SizedBox(height: 15),
          ElevatedButton(onPressed: () => game.startNewGame(), style: buttonStyle, child: const Text('Restart Level')),
          const SizedBox(height: 15),
          ElevatedButton(onPressed: () { game.overlays.remove('PauseMenu'); game.overlays.add('MainMenu'); }, style: buttonStyle, child: const Text('Main Menu')),
          const SizedBox(height: 15),
          ElevatedButton(onPressed: () => SystemNavigator.pop(), style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent.shade700, foregroundColor: Colors.white), child: const Text('Exit Game')),
        ],
      ),
    ),
  );
}

// 4. Game Over Screen
Widget _buildGameOverOverlay(BuildContext context, AntHunterGame game) {
  final buttonStyle = ElevatedButton.styleFrom(
    foregroundColor: Colors.white, backgroundColor: Colors.blue.shade700,
    textStyle: const TextStyle(fontFamily: 'SairaStencil', fontSize: 20, fontWeight: FontWeight.bold),
    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
  );

  return Container(
    color: Colors.black.withOpacity(0.8),
    child: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('GAME OVER', style:
          TextStyle(color: Colors.redAccent, fontSize: 50, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Text('Final Score: ${game.score}', style: const TextStyle(color: Colors.white, fontSize: 30)),
          Text('Red Eaten: ${game.redAntsEaten}', style: const TextStyle(color: Colors.white, fontSize: 24)),
          Text('Black Eaten: ${game.blackAntsEaten}', style: const TextStyle(color: Colors.white, fontSize: 24)),
          const SizedBox(height: 40),
          ElevatedButton(onPressed: () => game.startNewGame(), style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade700, foregroundColor: Colors.white), child: const Text('Restart Level')),
          const SizedBox(height: 15),
          ElevatedButton(onPressed: () { game.overlays.remove('GameOver'); game.overlays.add('MainMenu'); }, style: buttonStyle, child: const Text('Main Menu')),
        ],
      ),
    ),
  );
}

// 5. In-Game Pause Button Overlay
Widget _buildPauseButtonOverlay(BuildContext context, AntHunterGame game) {
  return SafeArea(
    child: Align(
      alignment: Alignment.topRight,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: IconButton(icon: const Icon(Icons.pause_circle_filled, color: Colors.white, size: 50), onPressed: () => game.pauseGame()),
      ),
    ),
  );
}

// --- POPUP DIALOGS ---

void _showScoreBoardDialog(BuildContext context, AntHunterGame game) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('🏆 ALL-TIME RECORDS', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Highest Score: ${game.allTimeHighScore}', style: const TextStyle(fontSize: 22, color: Colors.teal, fontWeight: FontWeight.bold)),
          const Divider(),
          Text('Total Red Ants Eaten: ${game.allTimeRedAnts}', style: const TextStyle(fontSize: 18, color: Colors.red)),
          Text('Total Black Ants Eaten: ${game.allTimeBlackAnts}', style: const TextStyle(fontSize: 18, color: Colors.black)),
        ],
      ),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))],
    ),
  );
}

void _showHelpDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('📖 How to Play & Survive', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold)),
      content: const SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('HOW TO SCORE', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green)),
            Text('✅ Red Ants: +3 Points. Fills Heat Bar.'),
            Text('🔥 Heat Mode: Eat 10 Red Ants. You fly 1.5x faster, ants move slower for 5 seconds!', style: TextStyle(fontStyle: FontStyle.italic)),
            SizedBox(height: 10),
            Text('HOW YOU LOSE POINTS', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.orange)),
            Text('❌ Black Ants: -2 Points. Fills Anger Bar.'),
            SizedBox(height: 10),
            Text('WHAT CAUSES DEATH (Health Reaches 0)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red)),
            Text('💀 Stung!: Touching a Red Ant from BEHIND cuts 5 Health.'),
            Text('💀 Rocks!: Eating 6 Black Ants triggers Anger Mode. They will throw rocks at you. Getting hit cuts 10 Health!'),
          ],
        ),
      ),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Got it!'))],
    ),
  );
}