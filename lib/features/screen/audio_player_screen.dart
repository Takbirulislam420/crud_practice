import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class AudioPlayerScreen extends StatefulWidget {
  const AudioPlayerScreen({super.key});

  @override
  AudioPlayerScreenState createState() => AudioPlayerScreenState();
}

class AudioPlayerScreenState extends State<AudioPlayerScreen> {
  late AudioPlayer player = AudioPlayer();
  Duration duration = Duration.zero;
  Duration position = Duration.zero;

  @override
  void initState() {
    super.initState();

    // Playlist
    // ignore: deprecated_member_use

    loadPlaylist(playlist);
  }

  // ignore: deprecated_member_use
  final playlist = ConcatenatingAudioSource(
    children: [
      AudioSource.uri(
        Uri.parse(
          "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3",
        ),
      ),
      AudioSource.uri(
        Uri.parse(
          "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3",
        ),
      ),
      AudioSource.uri(
        Uri.parse(
          "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3",
        ),
      ),
    ],
  );

  // ignore: deprecated_member_use
  Future<void> loadPlaylist(ConcatenatingAudioSource playlist) async {
    await player.setAudioSource(playlist);

    // listen duration
    player.durationStream.listen((d) {
      if (d != null) {
        setState(() => duration = d);
      }
    });

    // listen position
    player.positionStream.listen((p) {
      setState(() => position = p);
    });
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("Flutter Audio Player"),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Album art dummy
            Container(
              height: 250,
              width: 250,
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(Icons.music_note, color: Colors.white, size: 100),
            ),
            const SizedBox(height: 30),

            // Position Slider
            Slider(
              min: 0,
              max: duration.inSeconds.toDouble(),
              value: position.inSeconds.toDouble().clamp(
                0.0,
                duration.inSeconds.toDouble(),
              ),
              activeColor: Colors.blue,
              inactiveColor: Colors.white54,
              onChanged: (value) {
                player.seek(Duration(seconds: value.toInt()));
              },
            ),

            // Time labels
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  formatTime(position),
                  style: TextStyle(color: Colors.white),
                ),
                Text(
                  formatTime(duration),
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),

            const SizedBox(height: 40),

            // Controls
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //skip previous button
                IconButton(
                  iconSize: 45,
                  color: Colors.white,
                  onPressed: () => player.seekToPrevious(),
                  icon: Icon(Icons.skip_previous),
                ),
                StreamBuilder<PlayerState>(
                  stream: player.playerStateStream,
                  builder: (context, snapshot) {
                    final playerState = snapshot.data;
                    final playing = playerState?.playing;

                    if (playing == true) {
                      return IconButton(
                        iconSize: 60,
                        color: Colors.white,
                        icon: Icon(Icons.pause_circle),
                        onPressed: () => player.pause(),
                      );
                    } else {
                      return IconButton(
                        iconSize: 60,
                        color: Colors.white,
                        icon: Icon(Icons.play_circle),
                        onPressed: () => player.play(),
                      );
                    }
                  },
                ),
                //skip previous button
                IconButton(
                  iconSize: 45,
                  color: Colors.white,
                  onPressed: () => player.seekToNext(),
                  icon: Icon(Icons.skip_next),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Time formatting helper
  String formatTime(Duration d) {
    String minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    String seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }
}
