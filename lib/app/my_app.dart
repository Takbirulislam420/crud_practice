import 'package:crud/app/controller_binder.dart';
import 'package:crud/features/screen/audio_player_screen.dart';
import 'package:crud/features/screen/singup_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      initialBinding: ControllerBinder(),
      home: const AudioPlayerScreen(),

      /// From here i'm going to signupScreen
    );
  }
}
