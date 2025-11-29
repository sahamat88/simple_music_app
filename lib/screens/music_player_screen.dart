import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:simple_music_app/model/song.dart';
import '../widgets/player_controls.dart';
import '../widgets/playlist_tile.dart';

class MusicPlayerScreen extends StatefulWidget {
  const MusicPlayerScreen({super.key});

  @override
  State<MusicPlayerScreen> createState() => _MusicPlayerScreenState();
}

class _MusicPlayerScreenState extends State<MusicPlayerScreen> {
  late final AudioPlayer _player;

  final List<Song> _songs = const [
    Song(
      title: "Sunrise Drive",
      artist: "LoFi Collective",
      url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3",
      durationSeconds: 180,
    ),
    Song(
      title: "City Lights",
      artist: "Night Vibes",
      url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3",
      durationSeconds: 210,
    ),
    Song(
      title: "Ocean Waves",
      artist: "Chill Beats",
      url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3",
      durationSeconds: 195,
    ),
  ];

  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();
    _loadSong(0);
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _loadSong(int index) async {
    currentIndex = index;
    await _player.setUrl(_songs[index].url);
    _player.play();
    setState(() {});
  }

  void _next() {
    final next = (currentIndex + 1) % _songs.length;
    _loadSong(next);
  }

  void _previous() {
    final prev = (currentIndex - 1 + _songs.length) % _songs.length;
    _loadSong(prev);
  }

  @override
  Widget build(BuildContext context) {
    final song = _songs[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Simple Music Player"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          
          PlayerControls(
            player: _player,
            song: song,
            onNext: _next,
            onPrevious: _previous,
          ),

          const SizedBox(height: 8),

         
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Playlist",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ),

      
          Expanded(
            child: ListView.builder(
              itemCount: _songs.length,
              itemBuilder: (context, index) {
                final s = _songs[index];
                return PlaylistTile(
                  song: s,
                  index: index,
                  isCurrent: index == currentIndex,
                  onTap: () => _loadSong(index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
