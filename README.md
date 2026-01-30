# Chain Reaction Game

This is a simple implementation of the Chain Reaction game in Flutter. The game is played on a grid, and players take turns placing orbs in the cells. When a cell reaches its capacity, it explodes, and its orbs are distributed to the neighboring cells. The goal of the game is to eliminate all other players.

## Features

*   **Main Menu:** Allows you to select the number of players and the size of the grid.
*   **Game Screen:** Displays the game board and the current player.
*   **Game Logic:** Implements the rules of the game, including explosions and win conditions.
*   **UI:** Provides a simple and intuitive user interface.
*   **Animations:** Includes animations for the spheres in the cells.

## How to Play

1.  Select the number of players and the size of the grid in the main menu.
2.  Tap on a cell to place an orb. You can only place orbs in empty cells or cells that you own.
3.  When a cell reaches its capacity, it explodes, and its orbs are distributed to the neighboring cells. The capacity of a cell is determined by the number of its neighbors (e.g., a cell with four neighbors has a capacity of four).
4.  If an explosion causes a neighboring cell to reach its capacity, it also explodes. This can lead to a chain reaction.
5.  The game ends when only one player has orbs on the board.
