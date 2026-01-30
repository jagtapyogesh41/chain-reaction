import 'package:myapp/models/cell.dart';
import 'package:myapp/models/player.dart';

class GameLogic {
  int getCriticalMass(int row, int col, int rows, int cols) {
    int neighbors = 0;
    if (row > 0) neighbors++;
    if (row < rows - 1) neighbors++;
    if (col > 0) neighbors++;
    if (col < cols - 1) neighbors++;
    return neighbors;
  }

  List<List<int>> getNeighbors(int row, int col, int rows, int cols) {
    List<List<int>> neighbors = [];
    if (row > 0) neighbors.add([row - 1, col]);
    if (row < rows - 1) neighbors.add([row + 1, col]);
    if (col > 0) neighbors.add([row, col - 1]);
    if (col < cols - 1) neighbors.add([row, col + 1]);
    return neighbors;
  }

  List<List<Cell>> createEmptyBoard(int rows, int cols) {
    return List.generate(
        rows,
        (r) => List.generate(
            cols, (c) => Cell(limit: getCriticalMass(r, c, rows, cols))));
  }

  Map<Player, int> getLiveCounts(List<List<Cell>> board) {
    Map<Player, int> liveCounts = {
      Player.player1: 0,
      Player.player2: 0,
      Player.player3: 0,
      Player.player4: 0,
    };
    for (var row in board) {
      for (var cell in row) {
        if (cell.owner != null) {
          liveCounts[cell.owner!] = (liveCounts[cell.owner] ?? 0) + 1;
        }
      }
    }
    return liveCounts;
  }

  Player? getWinner(
      List<List<Cell>> board, Map<Player, bool> hasPlayed, int playersCount) {
    final liveCounts = getLiveCounts(board);
    final activePlayers = Player.values.sublist(0, playersCount);

    if (activePlayers.any((p) => !hasPlayed[p]!)) return null;

    final contenders = activePlayers.where((p) => (liveCounts[p] ?? 0) > 0).toList();
    return contenders.length == 1 ? contenders[0] : null;
  }

  Player getNextPlayer(
    Player currentPlayer,
    int playersCount,
    Map<Player, bool> hasPlayed,
    Map<Player, int> liveCounts,
  ) {
    final order = Player.values.sublist(0, playersCount);
    final startIndex = order.indexOf(currentPlayer);
    for (int i = 1; i <= order.length; i++) {
      final candidate = order[(startIndex + i) % order.length];
      if (!(hasPlayed[candidate]! && (liveCounts[candidate] ?? 0) == 0)) {
        return candidate;
      }
    }
    return currentPlayer;
  }
}
