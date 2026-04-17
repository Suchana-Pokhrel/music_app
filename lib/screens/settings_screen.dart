import 'package:flutter/material.dart';
import 'package:music_app/data/song_data.dart';
import 'package:music_app/models/song.dart';
import 'package:music_app/widgets/song_app_custom_widgets/custom_switch_toggle.dart';
import 'package:music_app/widgets/app_top_bottom_widget/custom_app_bar.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _selectedValue = false;
  Color get backgroundColor => _selectedValue ? Colors.black : Colors.white;
  Color get foregroundColor => _selectedValue ? Colors.white : Colors.black;
  final List<Song> totalSong = SongData.allSongDetails();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: CustomAppBar(text: 'Settings', containerWidget: Container()),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _settingAppearanceWidgets(
              textHead: 'Appearance',
              text: 'Theme',
              icon: _selectedValue ? Icons.nightlight : Icons.sunny,
              size: 30,
            ),

            _settingLibraryStatisticsWidgets(
              textHead: 'Library Statistics',
              text: 'Total Songs',
              icon: Icons.music_note,
              size: 30,
            ),
          ],
        ),
      ),
    );
  }

  SizedBox _settingLibraryStatisticsWidgets({
    required String textHead,
    required String text,
    required IconData icon,
    required double size,
  }) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        color: _selectedValue
            ? const Color.fromARGB(255, 50, 50, 74)
            : Colors.white,
        elevation: 1,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                textHead,
                style: TextStyle(fontSize: 20, color: foregroundColor),
              ),
              Divider(color: const Color.fromARGB(255, 209, 209, 209)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(icon),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          text,
                          style: TextStyle(color: foregroundColor),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    totalSong.length.toString(),
                    style: TextStyle(fontSize: 18, color: foregroundColor),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  SizedBox _settingAppearanceWidgets({
    required String textHead,
    required String text,
    required IconData icon,
    required double size,
  }) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        color: _selectedValue
            ? const Color.fromARGB(255, 50, 50, 74)
            : Colors.white,
        elevation: 1,

        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                textHead,
                style: TextStyle(fontSize: 20, color: foregroundColor),
              ),
              Divider(color: const Color.fromARGB(255, 209, 209, 209)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(icon, color: Colors.amber, size: 30),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          text,
                          style: TextStyle(color: foregroundColor),
                        ),
                      ),
                    ],
                  ),

                  CustomSwitchToggle(
                    selectedValue: _selectedValue,
                    onChanged: (value) => setState(() {
                      _selectedValue = value;
                    }),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
