import 'package:flutter/material.dart';
import 'package:myapp/game/game.dart';
import 'package:myapp/game/game_logic.dart';
import 'package:myapp/models/box_size.dart';
import 'package:myapp/services/sound_service.dart';
import 'package:myapp/ui/widgets/cell_widget.dart';
import 'package:myapp/utils/get_player_color.dart';
import 'package:provider/provider.dart';
import 'package:myapp/game/game_state.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  _GameScreenState createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late Game game;
  final SoundService _soundService = SoundService();

  @override
  void initState() {
    super.initState();
    final gameState = Provider.of<GameState>(context, listen: false);
    final rows = gameState.boxSize == BoxSize.normal ? 12 : 10;
    final cols = gameState.boxSize == BoxSize.normal ? 8 : 6;
    game = Game(gameState: gameState, gameLogic: GameLogic(), rows: rows, cols: cols);
    game.winnerNotifier.addListener(_showWinnerDialog);
  }

  @override
  void dispose() {
    game.winnerNotifier.removeListener(_showWinnerDialog);
    super.dispose();
  }

  void _showWinnerDialog() {
    if (game.winnerNotifier.value != null) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Game Over'),
          content: Text('${game.winnerNotifier.value} wins!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              child: const Text('Play Again'),
            ),
          ],
        ),
      );
    }
  }

  void _showSettingsDialog() {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Settings'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('Sound'),
                trailing: Switch(
                  value: _soundService.isSoundOn,
                  onChanged: (value) {
                    setState(() {
                      _soundService.toggleSound();
                    });
                  },
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _showConfirmationDialog('Reset Game?', () => game.resetGame());
              },
              child: const Text('Reset'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _showConfirmationDialog('Quit Game?', () => Navigator.of(context).pop());
              },
              child: const Text('Quit'),
            ),
          ],
        ),
      ),
    );
  }

  void _showConfirmationDialog(String title, VoidCallback onConfirm) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              onConfirm();
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chain Reaction'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: _showSettingsDialog,
          ),
        ],
      ),
      body: Consumer<GameState>(
        builder: (context, gameState, child) {
          if (gameState.board.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          final cols = gameState.boxSize == BoxSize.normal ? 8 : 6;
          return Column(
            children: [
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: cols,
                  ),
                  itemBuilder: (context, index) {
                    final row = index ~/ cols;
                    final col = index % cols;
                    final cell = gameState.board[row][col];
                    return GestureDetector(
                      onTap: () => game.handleCellTap(row, col),
                      child: CellWidget(cell: cell),
                    );
                  },
                  itemCount: gameState.board.length * cols,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8.0),
                color: getPlayerColor(gameState.currentPlayer),
                child: Center(
                  child: Text(
                    '${gameState.currentPlayer} to move',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
