import 'package:flutter/material.dart';
import 'package:myapp/providers/theme_provider.dart';
import 'package:myapp/ui/start_screen.dart';
import 'package:myapp/ui/game_screen.dart';
import 'package:myapp/utils/theme.dart';
import 'package:provider/provider.dart';
import 'package:myapp/game/game_state.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => GameState()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Chain Reaction',
            theme: themeProvider.appTheme == AppTheme.ocean ? oceanTheme : lightTheme,
            darkTheme: darkTheme,
            themeMode: themeProvider.themeMode,
            home: const StartScreen(),
            routes: {
              '/game': (context) => const GameScreen(),
            },
          );
        },
      ),
    );
  }
}
