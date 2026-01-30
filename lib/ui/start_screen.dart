import 'package:flutter/material.dart';
import 'package:myapp/game/game_state.dart';
import 'package:myapp/models/box_size.dart';
import 'package:myapp/providers/theme_provider.dart';
import 'package:provider/provider.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gameState = Provider.of<GameState>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Chain Reaction',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 10),
              const Text(
                'Select players, theme, and box size.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 40),
              const Text('Players', style: TextStyle(color: Colors.white, fontSize: 18)),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [2, 3, 4].map((players) {
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => gameState.setNumberOfPlayers(players),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: gameState.numberOfPlayers == players ? Colors.grey[800] : Colors.grey[900],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(child: Text(players.toString(), style: const TextStyle(color: Colors.white, fontSize: 16))),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 30),
              const Text('Theme', style: TextStyle(color: Colors.white, fontSize: 18)),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => themeProvider.toggleTheme(),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: themeProvider.appTheme == AppTheme.light ? Colors.grey[800] : Colors.grey[900],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(child: Text('Light', style: TextStyle(color: Colors.white, fontSize: 16))),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => themeProvider.toggleTheme(),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: themeProvider.appTheme == AppTheme.dark ? Colors.grey[800] : Colors.grey[900],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(child: Text('Dark', style: TextStyle(color: Colors.white, fontSize: 16))),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => themeProvider.setOceanTheme(),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: themeProvider.appTheme == AppTheme.ocean ? Colors.grey[800] : Colors.grey[900],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(child: Text('Ocean', style: TextStyle(color: Colors.white, fontSize: 16))),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              const Text('Box size', style: TextStyle(color: Colors.white, fontSize: 18)),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => gameState.setBoxSize(BoxSize.normal),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: gameState.boxSize == BoxSize.normal ? Colors.grey[800] : Colors.grey[900],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(child: Text('Normal', style: TextStyle(color: Colors.white, fontSize: 16))),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => gameState.setBoxSize(BoxSize.small),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: gameState.boxSize == BoxSize.small ? Colors.grey[800] : Colors.grey[900],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(child: Text('Small', style: TextStyle(color: Colors.white, fontSize: 16))),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pushNamed('/game'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[800],
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Start', style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
