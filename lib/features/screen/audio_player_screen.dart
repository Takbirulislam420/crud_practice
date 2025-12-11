import 'package:crud/features/widget/audio_player_card.dart';
import 'package:flutter/material.dart';

class AudioPlayerScreen extends StatefulWidget {
  const AudioPlayerScreen({super.key});

  @override
  State<AudioPlayerScreen> createState() => _AudioPlayerScreenState();
}

class _AudioPlayerScreenState extends State<AudioPlayerScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: AudioPlayerCard(
              url:
                  "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3",
              title: "A Morning Prayer for Gratitude",
              subtitle: "Read by Daily Devotions",
              thumbnail: Container(color: Colors.green.shade100),
            ),
          ),
        ],
      ),
    );
  }
}
