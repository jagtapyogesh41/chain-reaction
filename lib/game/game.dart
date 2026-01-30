import 'package:flutter/material.dart';
import 'package:myapp/game/game_logic.dart';
import 'package:myapp/game/game_state.dart';
import 'package:myapp/models/cell.dart';
import 'package:myapp/models/player.dart';
import 'package:myapp/services/sound_service.dart';

class Game {
  final GameState gameState;
  final GameLogic gameLogic;
  final int rows;
  final int cols;
  final ValueNotifier<Player?> winnerNotifier = ValueNotifier(null);
  final SoundService _soundService = SoundService();

  Game({
    required this.gameState,
    required this.gameLogic,
    required this.rows,
    required this.cols,
  }) {
    gameState.setBoard(gameLogic.createEmptyBoard(rows, cols));
  }

  void handleCellTap(int row, int col) {
    if (gameState.isAnimating) return;

    final cell = gameState.board[row][col];
    if (cell.owner != null && cell.owner != gameState.currentPlayer) return;

    _soundService.playSound('click.wav');

    gameState.setHasPlayed(Map.from(gameState.hasPlayed)..[gameState.currentPlayer] = true);

    final newBoard = List<List<Cell>>.from(
        gameState.board.map((row) => List<Cell>.from(row)));
    newBoard[row][col].count++;
    newBoard[row][col].owner = gameState.currentPlayer;
    gameState.setBoard(newBoard);

    if (newBoard[row][col].count >= newBoard[row][col].limit) {
      explode(row, col);
    } else {
      endTurn();
    }
  }

  void explode(int row, int col) async {
    gameState.setAnimating(true);
    _soundService.playSound('explosion.wav');

    final List<List<int>> queue = [[row, col]];

    while (queue.isNotEmpty) {
      final current = queue.removeAt(0);
      final r = current[0];
      final c = current[1];

      if (gameState.board[r][c].count < gameState.board[r][c].limit) continue;

      final neighbors = gameLogic.getNeighbors(r, c, rows, cols);
      final newBoard = List<List<Cell>>.from(
          gameState.board.map((row) => List<Cell>.from(row)));

      newBoard[r][c].count -= newBoard[r][c].limit;
      if (newBoard[r][c].count == 0) newBoard[r][c].owner = null;

      for (var n in neighbors) {
        final nr = n[0];
        final nc = n[1];
        newBoard[nr][nc].owner = gameState.currentPlayer;
        newBoard[nr][nc].count++;
        if (newBoard[nr][nc].count >= newBoard[nr][nc].limit) {
          queue.add([nr, nc]);
        }
      }
      gameState.setBoard(newBoard);
      await Future.delayed(const Duration(milliseconds: 300));
    }

    final winner = gameLogic.getWinner(
        gameState.board, gameState.hasPlayed, gameState.numberOfPlayers);
    if (winner != null) {
      winnerNotifier.value = winner;
    } else {
      endTurn();
    }
  }

  void endTurn() {
    final liveCounts = gameLogic.getLiveCounts(gameState.board);
    final nextPlayer = gameLogic.getNextPlayer(gameState.currentPlayer,
        gameState.numberOfPlayers, gameState.hasPlayed, liveCounts);
    gameState.setCurrentPlayer(nextPlayer);
    gameState.setAnimating(false);
  }

  void resetGame() {
    gameState.setBoard(gameLogic.createEmptyBoard(rows, cols));
    gameState.setCurrentPlayer(Player.player1);
    gameState.setHasPlayed({
      Player.player1: false,
      Player.player2: false,
      Player.player3: false,
      Player.player4: false,
    });
    winnerNotifier.value = null;
  }
}
