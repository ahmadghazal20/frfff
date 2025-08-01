import 'package:flutter/material.dart';

class ExpandedWidget extends StatelessWidget {
  const ExpandedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: Row(
      children: [
        Expanded(
          flex: 1,
          child: Container(
            color: Colors.red,
            height: 100,
            child: const Center(child: Text('Expanded 1')),
          ),
        ),
        Expanded(
          flex: 2,
          child: Container(
            color: Colors.blue,
            height: 100,
            child: const Center(child: Text('Expanded 2')),
          ),
        ),
        Expanded(
          flex: 3,
          child: Container(
            color: Colors.green,
            height: 100,
            child: const Center(child: Text('Expanded 3')),
          ),
        ),
      ],
    ));
  }
}
