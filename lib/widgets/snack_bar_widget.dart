import 'package:flutter/material.dart';

class SnackBarWidget extends StatelessWidget {
  const SnackBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(onPressed: () {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('This is a SnackBar!'),
          action: SnackBarAction(
            label: 'exit',
            onPressed: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
            },
          ),
        ),
      );
    }, child: Text('Show SnackBar'));
  }
}