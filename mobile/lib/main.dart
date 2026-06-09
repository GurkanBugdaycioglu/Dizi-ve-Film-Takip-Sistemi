import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile/di/get_it.dart' as get_it;
import 'package:mobile/presentation/journeys/home/home_screen.dart';
import 'package:mobile/presentation/movie_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  unawaited(
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]),
  );
  unawaited(get_it.init());
  runApp(MovieApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie App',
      debugShowCheckedModeBanner: false,
      // 💡 This block tells the Windows engine to listen to mouse drags as touch inputs
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        dragDevices: {
          PointerDeviceKind.touch, // Hand tracking (Mobile)
          PointerDeviceKind.mouse, // 👈 THIS UNLOCKS YOUR MOUSE CLICK-AND-DRAG!
          PointerDeviceKind.trackpad,
        },
      ),
      home: const HomeScreen(),
    );
  }
}
