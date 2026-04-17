import 'package:flutter/material.dart';
import 'package:music_app/models/song.dart';
import 'package:music_app/widgets/app_top_bottom_widget/custom_app_bar.dart';
import 'package:music_app/widgets/song_app_custom_widgets/custom_song_listview.dart';

class PlaylistScreen extends StatefulWidget {
  final List<Song> allPlaylist;
  const PlaylistScreen({super.key, required this.allPlaylist});

  @override
  State<PlaylistScreen> createState() => _PlaylistScreenState();
}

class _PlaylistScreenState extends State<PlaylistScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController artistController = TextEditingController();
  TextEditingController songController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    nameController.text;
    artistController.text;
    songController.text;
  }

  @override
  void dispose() {
    nameController.dispose();
    artistController.dispose();
    songController.dispose();
    super.dispose();
  }

  void addFormData() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add New Song'),
        content: _addDataForm(),
        actions: [_addFormButton(context)],
      ),
    );
  }

  Row _addFormButton(BuildContext context) {
    return Row(
      children: [
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (formKey.currentState!.validate()) {
              setState(() {
                widget.allPlaylist.add(
                  Song(
                    songTitle: nameController.text.trim(),
                    songArtist: artistController.text.trim(),
                    songUrl: songController.text.trim(),
                  ),
                );
              });
            }
          },
          child: Text('Save'),
        ),
      ],
    );
  }

  Form _addDataForm() {
    return Form(
      key: formKey,
      child: Column(
        children: [
          TextFormField(
            controller: nameController,
            decoration: InputDecoration(labelText: 'Song Title'),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter song title';
              }
              return null;
            },
          ),
          TextFormField(
            controller: artistController,
            decoration: InputDecoration(labelText: 'Song Artist'),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter artist name'; //return this if the field is empty or with white space.
              }
              return null;
            },
          ),
          TextFormField(
            controller: songController,
            decoration: InputDecoration(labelText: 'Song Url'),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter song url';
              }
              // regex for a valid URL pattern.
              String urlPattern =
                  r'^((?:|http:\/\/www\.|https:\/\/www\.|http:\/\/|https:\/\/)[a-z0-9]+([\-\.]{1}[a-z0-9]+)([-A-Z0-9.]*)(/[-A-Z0-9+&@#\/%=~_|!:,.;]*)?(\?[A-Z0-9+&@#\/%=~_|!:,.;]*)?)$';

              RegExp regExp = RegExp(urlPattern);
              if (!regExp.hasMatch(urlPattern)) {
                return 'Please enter a valid Url';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        text: 'My Playlist',
        containerWidget: Container(
          padding: EdgeInsets.all(16),
          child: IconButton.filled(
            onPressed: addFormData,
            icon: Icon(Icons.add),
            tooltip: 'Add Songs',
            color: Colors.white,
            style: IconButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 89, 8, 103),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 20),
              SongListview(
                listOfSongs: widget.allPlaylist,
                onDelete: (index) => setState(() {
                  widget.allPlaylist.removeAt(index);
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
