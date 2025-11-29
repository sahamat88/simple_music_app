import 'package:flutter/material.dart';
import 'package:simple_music_app/model/song.dart';

class PlaylistTile extends StatelessWidget {
  final Song song;
  final int index;
  final bool isCurrent;
  final VoidCallback onTap;

  const PlaylistTile({
    super.key,
    required this.song,
    required this.index,
    required this.isCurrent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isCurrent ? Colors.deepPurple.shade50 : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: CircleAvatar(child: Text('${index + 1}')),
        title: Text(
          song.title,
          style: TextStyle(
            fontWeight: isCurrent ? FontWeight.bold : FontWeight.w500,
          ),
        ),
        subtitle: Text(song.artist),
        trailing: isCurrent
            ? const Icon(Icons.equalizer)
            : const Icon(Icons.play_arrow),
        onTap: onTap,
      ),
    );
  }
}
