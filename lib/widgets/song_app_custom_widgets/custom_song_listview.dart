import 'package:flutter/material.dart';
import 'package:music_app/models/song.dart';

class SongListview extends StatelessWidget {
  final List<Song> listOfSongs;
  final Function(int) onDelete;
  const SongListview({
    super.key,
    required this.listOfSongs,
    required this.onDelete,
  });

  void deleteAlertBox(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color.fromARGB(255, 50, 49, 49),
        content: Text(
          'Remove from playlist?',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(
                onPressed: () {
                  onDelete(index);
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 101, 186, 255),
                ),
                child: Text('Delete', style: TextStyle(color: Colors.white)),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },

                child: Text('Cancel'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: ListView.builder(
        itemBuilder: (context, index) => GestureDetector(
          onLongPress: () => deleteAlertBox(context, index),
          child: Card(
            elevation: 1,
            child: ListTile(
              leading: Icon(Icons.music_note),
              title: Text(listOfSongs[index].songTitle),
              subtitle: Text(listOfSongs[index].songArtist),
              trailing: Icon(Icons.queue_music),
              onTap: () => Navigator.pushNamed(
                context,
                '/nowPlaying',
                arguments: {'musicList': listOfSongs, 'index': index},
              ),
            ),
          ),
        ),
        itemCount: listOfSongs.length,
      ),
    );
  }
}
