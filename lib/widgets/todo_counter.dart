import 'package:flutter/material.dart';

/// Лічильник «виконано N з M» для AppBar.
class TodoCounter extends StatelessWidget {
  const TodoCounter({super.key, required this.done, required this.total});

  final int done;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Center(child: Text('виконано $done з $total')),
    );
  }
}
