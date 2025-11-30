import 'package:flutter/material.dart';
import 'package:music_xo_player/screens/music_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: MusicScreen(),
      theme: ThemeData(
        
      ),

    );
  }

}
