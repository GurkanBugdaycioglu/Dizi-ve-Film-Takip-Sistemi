import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

class LoadingCircle extends StatefulWidget {
  final double size;

  const LoadingCircle({super.key, required this.size});

  @override
  State<LoadingCircle> createState() => _LoadingCircleState();
}

class _LoadingCircleState extends State<LoadingCircle> {
  late final FileLoader _fileLoader;
  RiveWidgetController? _controller;

  @override
  void initState() {
    super.initState();
    _fileLoader = FileLoader.fromAsset(
      'assets/animations/loading_circle.riv',
      riveFactory: Factory.rive,
    );
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: RiveWidgetBuilder(
        fileLoader: _fileLoader,
        controller: (file) {
          return RiveWidgetController(
            file,
            artboardSelector: const ArtboardDefault(),
          );
        },
        builder: (context, state) => switch (state) {
          RiveLoading() => const Center(child: CircularProgressIndicator()),
          RiveFailed() => const Center(
            child: Icon(Icons.error, color: Colors.red),
          ),
          RiveLoaded() => RiveWidget(
            controller: state.controller,
            fit: Fit.contain,
          ),
        },
      ),
    );
  }
}
