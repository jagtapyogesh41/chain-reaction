import 'package:flutter/foundation.dart';
import 'package:myapp/models/cell.dart';
import 'package:myapp/models/player.dart';
import 'package:myapp/models/box_size.dart';

class GameState with ChangeNotifier {
  late List<List<Cell>> _board;
  Player _currentPlayer = Player.player1;
  bool _isAnimating = false;
  int _numberOfPlayers = 2;
  Map<Player, bool> _hasPlayed = {};
  BoxSize _boxSize = BoxSize.normal;

  GameState() {
    _initializeHasPlayed();
  }

  List<List<Cell>> get board => _board;
  Player get currentPlayer => _currentPlayer;
  bool get isAnimating => _isAnimating;
  int get numberOfPlayers => _numberOfPlayers;
  Map<Player, bool> get hasPlayed => _hasPlayed;
  BoxSize get boxSize => _boxSize;

  void _initializeHasPlayed() {
    _hasPlayed.clear();
    for (int i = 0; i < _numberOfPlayers; i++) {
      _hasPlayed[Player.values[i]] = false;
    }
  }

  void setBoard(List<List<Cell>> board) {
    _board = board;
    notifyListeners();
  }

  void setCurrentPlayer(Player player) {
    _currentPlayer = player;
    notifyListeners();
  }

  void setAnimating(bool isAnimating) {
    _isAnimating = isAnimating;
    notifyListeners();
  }

  void setNumberOfPlayers(int players) {
    _numberOfPlayers = players;
    _initializeHasPlayed();
    notifyListeners();
  }

  void setHasPlayed(Map<Player, bool> hasPlayed) {
    _hasPlayed = hasPlayed;
    notifyListeners();
  }

  void setBoxSize(BoxSize size) {
    _boxSize = size;
    notifyListeners();
  }
}
