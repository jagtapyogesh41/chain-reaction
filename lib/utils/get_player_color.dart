import 'package:flutter/material.dart';
import 'package:myapp/models/player.dart';

Color getPlayerColor(Player? player) {
  switch (player) {
    case Player.player1:
      return Colors.red;
    case Player.player2:
      return Colors.blue;
    case Player.player3:
      return Colors.green;
    case Player.player4:
      return Colors.yellow;
    default:
      return Colors.grey;
  }
}
