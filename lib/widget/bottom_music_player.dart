import 'package:flutter/material.dart';
import '../models/song.dart';
import 'package:flutter/cupertino.dart';

class BottomMusicPlayer extends StatefulWidget {
  final Song? song;

  const BottomMusicPlayer({super.key, required this.song});

  @override
  State<BottomMusicPlayer> createState() => _BottomMusicPlayerState();
}

class _BottomMusicPlayerState extends State<BottomMusicPlayer> {
  bool isPlaying = false;

  @override
  Widget build(BuildContext context) {
    final platform = Theme.of(context).platform;

    return Container(
      height: 70,
      color: Colors.grey[900],

      child: Row(
        children: [
          const SizedBox(width: 10),

          const Icon(Icons.music_note, color: Colors.white),

          const SizedBox(width: 10),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Now Playing", style: TextStyle(color: Colors.white)),

              Text(
                widget.song != null
                    ? "${widget.song!.title} - ${widget.song!.artist}"
                    : "No song playing",
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),

          const Spacer(),

          if (platform == TargetPlatform.iOS)
            CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () {
                setState(() {
                  isPlaying = !isPlaying;
                });
              },
              child: Icon(
                isPlaying ? Icons.pause_circle : Icons.play_circle,
                size: 36,
                color: Colors.white,
              ),
            )
          else
            IconButton(
              icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
              color: Colors.white,
              onPressed: () {
                setState(() {
                  isPlaying = !isPlaying;
                });
              },
            ),

          const SizedBox(width: 10),
        ],
      ),
    );
  }
}
