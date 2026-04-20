# MATLAB RPG Dungeon Adventure

A small point-and-click RPG built in MATLAB. You play as a knight exploring an abandoned dungeon, surviving enemy encounters, and defeating a dragon to escape.

<p align="center">
  <img src="pixil-frame-0.PNG" alt="Sprite sheet used for the MATLAB RPG game" width="520">
</p>

## Visual Preview

```mermaid
flowchart TD
    A[Intro] --> B[Main Room]
    B --> C[Left Room<br/>Skeleton]
    B --> D[Right Room<br/>Skeleton]
    B --> E[Enemy Room]
    E --> F[Dragon Room]
    F --> G[Escape / End Screen]
```

## Overview

This project uses a tile-based sprite system and a custom `simpleGameEngine` class to draw rooms, handle mouse input, and run a short dungeon adventure. The game is driven entirely through on-screen clicks rather than keyboard controls.

## Features

- Intro and story setup
- Room-to-room exploration using clickable arrows
- Dice-roll combat against enemies
- Health tracked with heart icons
- Dragon boss fight
- Replay screen at the end of a run

## Requirements

- MATLAB
- All project files kept in the same folder
- `simpleGameEngine.m`
- `pixil-frame-0.PNG`

If MATLAB reports missing functions such as `imresize` or `imshow`, you may need the Image Processing Toolbox.

## How to Run

1. Open this folder in MATLAB.
2. Set the MATLAB Current Folder to this project directory.
3. Run the main game script:

```matlab
DnD_and_a_snake
```

## How to Play

- Click anywhere on the intro screen to begin.
- In the main room, click the arrows to explore different rooms.
- Click the door when the game gives you a way to leave or finish a section.
- In battle rooms, click the roll button to roll the die.
- If your roll is higher than the enemy's roll, the enemy loses health.
- If the enemy roll is higher, you lose a heart.
- If both rolls match, no one takes damage.
- After clearing the first enemy encounter, continue to the dragon room and win the final fight.
- On the game over screen, click `YES` to play again or `NO` to quit.

## Project Files

- `DnD_and_a_snake.m` - main playable version of the game
- `RPG_game.m` - earlier version of the project
- `Copy_of_RPG_game.m` - backup or alternate version
- `simpleGameEngine.m` - engine used for drawing scenes and collecting input
- `pixil-frame-0.PNG` - sprite sheet used for the game's art

## Notes

- The game uses mouse input only.
- Combat is randomized with six-sided dice rolls.
- Player health is shown with heart icons near the bottom of the scene.
- On case-sensitive systems, you may need to update the sprite filename in the scripts from `pixil-frame-0.png` to `pixil-frame-0.PNG`.
