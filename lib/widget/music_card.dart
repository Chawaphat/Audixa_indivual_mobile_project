import 'package:flutter/material.dart';
import '../models/song.dart';

class MusicCard extends StatelessWidget {
  final Song song;
  final Function(Song) onPlay;
  const MusicCard({super.key, required this.song, required this.onPlay});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[900],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Image.network(
              song.coverUrl,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              song.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              song.artist,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ),

          IconButton(
            onPressed: () {
              onPlay(song);
            },
            icon: const Icon(Icons.play_circle_fill),
            color: Colors.green,
          ),
        ],
      ),
    );
  }
}
