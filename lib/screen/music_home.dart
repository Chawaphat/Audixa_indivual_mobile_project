import 'package:flutter/material.dart';
import '../data/mock_song.dart';
import '../models/song.dart';
import '../widget/music_card.dart';
import '../widget/bottom_music_player.dart';

class MusicHomeScreen extends StatefulWidget {
  const MusicHomeScreen({super.key});

  @override
  State<MusicHomeScreen> createState() => _MusicHomeScreenState();
}

class _MusicHomeScreenState extends State<MusicHomeScreen> {
  int selectedNavigationIndex = 0;
  Song? currentSong;
  bool autoPlay = false;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    if (width < 600) {
      return mobileLayout();
    } else {
      return desktopLayout();
    }
  }

  Widget mobileLayout() {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "AUDIXA",
          style: TextStyle(
            fontFamily: 'abode',
            fontSize: 50,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            topNavigationBar(),
            Expanded(
              child: selectedNavigationIndex == 0
                  ? musicGrid()
                  : nowPlayingScreen(),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomMusicPlayer(song: currentSong),
    );
  }

  Widget desktopLayout() {
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            desktopNavigationRail(),
            const VerticalDivider(width: 2, thickness: 1),

            Expanded(
              child: Column(
                children: [
                  AppBar(
                    title: Text(
                      "AUDIXA",
                      style: TextStyle(
                        fontFamily: 'abode',
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Expanded(
                    child: selectedNavigationIndex == 0
                        ? musicGrid()
                        : nowPlayingScreen(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomMusicPlayer(song: currentSong),
    );
  }

  Widget musicGrid() {
    final width = MediaQuery.sizeOf(context).width;

    int columnCount = 2;
    if (width >= 600) columnCount = 3;
    if (width >= 1200) columnCount = 5;

    return GridView.builder(
      padding: const EdgeInsets.all(16),

      itemCount: mockSongs.length,

      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columnCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),

      itemBuilder: (context, index) {
        return MusicCard(
          song: mockSongs[index],
          onPlay: (song) {
            setCurrentSong(song);
          },
        );
      },
    );
  }

  Widget nowPlayingScreen() {
    if (currentSong == null) {
      return const Center(child: Text("No song selected"));
    }

    return SingleChildScrollView(
      child: Center(
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    currentSong!.coverUrl,
                    width: MediaQuery.sizeOf(context).width * 0.5,
                    height: MediaQuery.sizeOf(context).width * 0.4,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  currentSong!.title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  currentSong!.artist,
                  style: const TextStyle(fontSize: 18, color: Colors.grey),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Auto Play"),
                    Switch.adaptive(
                      value: autoPlay,
                      onChanged: (value) {
                        setState(() {
                          autoPlay = value;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget topNavigationBar() {
    return NavigationBar(
      selectedIndex: selectedNavigationIndex,
      onDestinationSelected: (index) {
        setState(() {
          selectedNavigationIndex = index;
        });
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.library_music),
          label: "Library",
        ),
        NavigationDestination(icon: Icon(Icons.album), label: "Now Playing"),
      ],
    );
  }

  Widget desktopNavigationRail() {
    return NavigationRail(
      groupAlignment: 0.0,
      selectedIndex: selectedNavigationIndex,
      onDestinationSelected: (index) {
        setState(() {
          selectedNavigationIndex = index;
        });
      },
      labelType: NavigationRailLabelType.all,
      destinations: const [
        NavigationRailDestination(
          icon: Icon(Icons.library_music),
          label: Text("Library"),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.album),
          label: Text("Now Playing"),
        ),
      ],
    );
  }

  void setCurrentSong(Song song) {
    setState(() {
      currentSong = song;
    });
  }
}
