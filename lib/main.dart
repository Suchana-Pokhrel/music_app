import 'package:flutter/material.dart';
import 'package:music_app/screens/home_screen.dart';
import 'package:music_app/screens/now_playing_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {'/': (context) => HomeScreen()},
      onGenerateRoute: (settings) {
        if (settings.name == '/nowPlaying') {
          final args = settings.arguments as Map;
          return MaterialPageRoute(
            builder: (context) => NowPlayingScreen(
              playList: args['musicList'],
              initialIndex: args['index'],
            ),
          );
        }
        return null;
      },
    );
  }
}
