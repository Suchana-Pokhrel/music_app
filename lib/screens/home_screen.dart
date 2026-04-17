import 'package:flutter/material.dart';
import 'package:music_app/data/song_data.dart';
import 'package:music_app/models/song.dart';
import 'package:music_app/screens/now_playing_screen.dart';
import 'package:music_app/screens/playlist_screen.dart';
import 'package:music_app/screens/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<Song> musicList = SongData.allSongDetails();

  List get allScreenPages => [
    NowPlayingScreen(playList: musicList, initialIndex: 0),
    PlaylistScreen(allPlaylist: musicList),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: _buildBottomNavBar(),
      body: allScreenPages[selectedIndex],
    );
  }

  Widget _buildBottomNavBar() {
    return Theme(
      data: Theme.of(context).copyWith(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
      ),
      child: BottomNavigationBar(
        selectedItemColor: Colors.blue,
        currentIndex: selectedIndex,
        items: [
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                setState(() {
                  selectedIndex = 0;
                });
              },
              icon: Icon(Icons.music_note),
            ),
            label: 'Now Playing',
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                setState(() {
                  selectedIndex = 1;
                });
              },
              icon: Icon(Icons.playlist_add_outlined),
            ),
            label: 'Playlist',
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                setState(() {
                  selectedIndex = 2;
                });
              },
              icon: Icon(Icons.settings),
            ),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
