import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:music_app/models/song.dart';

class NowPlayingScreen extends StatefulWidget {
  final List<Song> playList;
  final int initialIndex;
  const NowPlayingScreen({
    super.key,
    required this.playList,
    required this.initialIndex,
  });

  @override
  State<NowPlayingScreen> createState() => _NowPlayingScreenState();
}

class _NowPlayingScreenState extends State<NowPlayingScreen> {
  late AudioPlayer audioPlayer; //this has no value yet declare in initstate.
  late int currentIndex;
  bool isPlaying = false;
  Duration maxLength = Duration.zero;
  Duration position = Duration.zero;

  //getting the current song
  Song get currentSong => widget.playList[currentIndex];

  @override
  void initState() {
    super.initState();
    audioPlayer = AudioPlayer();
    currentIndex = widget.initialIndex; //setting the starting song

    //running in background
    audioPlayer.onPositionChanged.listen((p) {
      setState(() {
        position = p;
      });
    });

    audioPlayer.onDurationChanged.listen((p) {
      setState(() {
        maxLength = p;
      });
    });
  }

  Future<void> play() async {
    await audioPlayer.play(UrlSource(currentSong.songUrl));
    setState(() {
      isPlaying = true;
    });
  }

  Future<void> pause() async {
    await audioPlayer.stop();
    setState(() {
      isPlaying = false;
    });
  }

  /// [skipNext] allows to skip to next muscic by updating the current index
  void skipNext() {
    if (currentIndex < widget.playList.length - 1) {
      currentIndex++;
      play();
    }
  }

  void prev() {
    if (currentIndex > 0) {
      currentIndex--;
      play();
    }
  }

  @override
  void dispose() {
    audioPlayer.stop();
    audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 300,
                height: 200,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: const Color.fromARGB(255, 202, 199, 199),
                      blurStyle: BlurStyle.outer,
                      blurRadius: 12,
                    ),
                  ],
                ),
                child: Icon(Icons.music_note, size: 70),
              ),
              Text(
                currentSong.songTitle,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
              ),
              Text(
                currentSong.songArtist,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w300),
              ),

              _playMusicSliderMethod(),
            ],
          ),
        ),
      ),
    );
  }

  Card _playMusicSliderMethod() {
    return Card(
      elevation: 2,
      child: Column(
        children: [
          Slider(
            value: position.inSeconds.toDouble(),
            min: 0,
            max: maxLength.inSeconds > 0
                ? maxLength.inSeconds.toDouble()
                : 1, //use this so that app doesnot crash
            onChanged: (value) {
              audioPlayer.seek(Duration(seconds: value.toInt()));
            },
          ),
          _controlButtonMethod(),
        ],
      ),
    );
  }

  Row _controlButtonMethod() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(onPressed: () => prev(), icon: Icon(Icons.skip_previous)),
        IconButton(
          onPressed: () => isPlaying ? pause() : play(),
          icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
        ),
        IconButton(onPressed: () => skipNext(), icon: Icon(Icons.skip_next)),
      ],
    );
  }
}
