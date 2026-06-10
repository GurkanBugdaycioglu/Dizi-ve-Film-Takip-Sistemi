import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

class LoadingCircle extends StatelessWidget {
  final double size;

  const LoadingCircle({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: const RiveAnimation.asset(
        'assets/animations/loading_circle.riv',
        animations: ['load'],
        fit: BoxFit.contain,
      ),
    );
  }
}
