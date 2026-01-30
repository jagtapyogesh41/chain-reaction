import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:myapp/models/cell.dart';
import 'package:myapp/ui/widgets/sphere_widget.dart';
import 'package:myapp/utils/get_player_color.dart';

class CellWidget extends StatefulWidget {
  final Cell cell;

  const CellWidget({super.key, required this.cell});

  @override
  _CellWidgetState createState() => _CellWidgetState();
}

class _CellWidgetState extends State<CellWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, width: 2.0),
        color: Colors.black,
      ),
      child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Stack(
              children: List.generate(widget.cell.count, (index) {
                final angle = 2 * math.pi * index / widget.cell.count + _controller.value * 2 * math.pi;
                final x = math.cos(angle) * 10;
                final y = math.sin(angle) * 10;
                return Center(
                  child: Transform.translate(
                    offset: Offset(x, y),
                    child: SphereWidget(color: getPlayerColor(widget.cell.owner)),
                  ),
                );
              }),
            );
          }),
    );
  }
}
