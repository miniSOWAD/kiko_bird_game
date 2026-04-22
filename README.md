# 🐦 KIKO BIRD

<p align="center">
<img src="https://capsule-render.vercel.app/api?type=waving&color=0:eab308,50:ef4444,100:3b82f6&height=220&section=header&text=KIKO%20BIRD&fontSize=58&fontColor=ffffff&animation=fadeIn&fontAlignY=35&desc=2D%20Pixel%20Art%20Arcade%20Survival%20Built%20with%20Flutter%20and%20Flame&descAlignY=60"/>
</p>

<p align="center">
<img alt="Flutter" src="https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter">
<img alt="Dart" src="https://img.shields.io/badge/Dart-3.x-blue?logo=dart">
<img alt="Flame Engine" src="https://img.shields.io/badge/Engine-Flame-orange">
<img alt="Platform" src="https://img.shields.io/badge/Platform-Web%20%7C%20Mobile-green">
<img alt="Game" src="https://img.shields.io/badge/Genre-2D%20Arcade%20Survival-red">
</p>

---

# 🚀 About The Project

**KIKO BIRD** is a fast-paced **2D arcade survival game** built using **Flutter** and the **Flame Game Engine**. 

You play as Kiko, a hungry bird navigating a dangerous pixel-art world. Your goal is to hunt for food while managing dynamic buff and debuff systems based on what you eat. 

* 🍓 **Hunt** red ants to score points and build speed.
* ⚠️ **Avoid** toxic black ants that fight back.
* 🪨 **Dodge** incoming projectiles when the swarm gets angry.
* 🏆 **Survive** to set new all-time high scores.

This project showcases **8-way sprite animation, state management, custom Flutter UI overlays, and complex entity interactions** across mobile and web.

---

# 🎮 Gameplay

The gameplay loop requires quick reflexes and risk management:

1. Use the virtual joystick to fly Kiko around the grid.
2. Eat Red Ants for points (+3) and to fill your **Heat Bar**.
3. Avoid Black Ants; eating them costs points (-2) and fills your **Anger Bar**.
4. Don't let Red Ants touch you from behind while moving down, or you take sting damage!
5. Survive as long as your health stays above zero.

---

# ✨ Features

## 🦅 Player System

* 8-way directional sprite rendering mathematically mapped to joystick angles.
* Smooth, continuous movement clamped to screen boundaries.
* Virtual joystick controls supporting both touch (mobile) and mouse drag (web).

## 🐜 Dynamic Ant Behaviors

* **Red Ants (Prey):** Reward points and build your Heat meter. Features a "back-attack" mechanic if they collide with you from behind.
* **Black Ants (Threat):** Deduct points and build the swarm's Anger meter.

## 🔥 Heat vs. 💢 Anger Mechanics

* **Heat Mode (Buff):** Eat 10 Red Ants to trigger a 5-second power-up. Kiko flies 1.5x faster, and the ants move 1.5x slower.
* **Anger Mode (Debuff):** Eat 6 Black Ants and the swarm becomes hostile. Black ants will actively spawn and throw rocks at Kiko, dealing heavy damage upon impact.

## 📱 Custom HUD & Menus

* Seamlessly integrated native Flutter UI overlays over the Flame engine.
* Pause functionality, Game Over screens, and a scrollable Help/Rules dialog.
* Global styling utilizing the custom **Saira Stencil** font.
* Lifetime stat tracking (All-Time High Score, Total Ants Eaten).

---

# 🎮 Controls

## Desktop & Web

| Action | Control |
|--------|---------|
| Move | Click and Drag Virtual Joystick |
| Pause | Top-Right Pause Button |

## Mobile

| Action | Control |
|--------|---------|
| Move | Touch Virtual Joystick |
| Pause | Top-Right Pause Button |

---

# 📊 HUD

The heads-up display provides real-time survival data:

* 🏆 **Score** (Current run)
* ❤️ **Health** (Starts at 100)
* 🔥 **Heat Bar** (Fills with Red Ants)
* 💢 **Anger Bar** (Fills with Black Ants)
* 🧮 **Hunt Counters** (Red & Black eaten)

---

# 🧱 Tech Stack

| Technology | Role |
|------------|------|
| Flutter | Cross‑platform framework & Overlay UI |
| Flame Engine | 2D game engine loop & physics |
| Dart | Core programming language |
| Canvas Rendering | Sprite rendering and game visuals |

---

# 📂 Project Structure

```text
lib/
│
├── main.dart                 # App entry point, theme, and UI Overlays
├── ant_hunter_game.dart      # Core game loop and state management
├── constants.dart            # Global game settings (speeds, limits)
│
└── components/
    ├── bird.dart             # Player logic, 8-way sprite mapping, movement
    ├── ant.dart              # Enemy logic, collisions, scoring
    ├── stone.dart            # Projectile mechanics for Anger mode
    ├── background.dart       # Tileable grid rendering
    └── hud.dart              # Flame-based text and progress bars
