import 'package:myapp/models/player.dart';

class Cell {
  int count;
  Player? owner;
  final int limit;

  Cell({this.count = 0, this.owner, required this.limit});
}
