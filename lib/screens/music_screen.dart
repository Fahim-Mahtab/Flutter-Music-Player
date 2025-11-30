import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:music_xo_player/data/music_data.dart';
import '../model/music_model.dart';

class MusicScreen extends StatefulWidget {
  const MusicScreen({super.key});

  @override
  State<MusicScreen> createState() => _MusicScreenState();
}

class _MusicScreenState extends State<MusicScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  final AudioCache _audioCache = AudioCache();
  bool isPlaying = false;
  Duration duration = Duration.zero;
  Duration position = Duration.zero;
  int currentSongIndex = 0;
  late List<Song> playlist;
  @override
  void initState() {
    super.initState();
    playlist = MusicData.playlist;
    _audioPlayer.onDurationChanged.listen((d) {
      //used to update the duration of the song when it
      // changes in the audio player and in the update ui
      setState(() {
        duration = d;
      });
    });
    _audioPlayer.onPositionChanged.listen((p) {
      //used to update the position of the song when it
      // changes in the audio player and in the update ui
      setState(() {
        position = p;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentSong = playlist[currentSongIndex];
    //used to get the current song from the playlist
    // based on the current song index


    return Scaffold(
      backgroundColor: Colors.grey[400],
      appBar: AppBar(
        title: const Text("Music Player"),
        centerTitle: true,
        backgroundColor: Colors.grey[100],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Card(
              color: Colors.grey[600],
              child: Column(
                children: [
                  SizedBox(height: 10),
                  Text(currentSong.songName),
                  Text(currentSong.artiestName),
                  SizedBox(height: 10),
                  Text("Song artist"),
                  Slider(
                    min: 0,
                    max: duration.inSeconds.toDouble(),
                    value: position.inSeconds.toDouble(),
                    onChanged: (value) async {
                      final newPosition = Duration(seconds: value.toInt());
                      await _audioPlayer.seek(newPosition);
                      if (!isPlaying) {
                        setState(() {
                          position = newPosition;
                        });
                      }
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "current time ${position.toString().split(".")[0]}",
                        ),
                        Text("Total time ${duration.toString().split(".")[0]}"),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: _previousSong,
                        icon: Icon(Icons.skip_previous),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            if (isPlaying) {
                              // pause
                              isPlaying = false;
                              _pauseSong();
                            } else {
                              //play
                              isPlaying = true;
                              _playSong(currentSongIndex);
                            }
                          });
                        },
                        icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                      ),
                      IconButton(
                        onPressed: _nextSong,
                        icon: Icon(Icons.skip_next),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Icon(Icons.music_note),
                Text(
                  "Playlist",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: BottomSheet(
                onClosing: () {},
                builder: (BuildContext context) {
                  return ListView.builder(
                    itemCount: playlist.length,
                    itemBuilder: (BuildContext context, index) {
                      final song = playlist[index];
                      final isCurrent = index == currentSongIndex;
                      return ListTile(
                        onTap: () {
                          setState(() {
                            currentSongIndex = index;
                            isPlaying = true;
                          });
                          _playSong(index);
                        },
                        leading: Icon(Icons.music_note),
                        title: Text(song.songName),
                        subtitle: Text(song.artiestName),
                        trailing: isCurrent
                            ? Icon(isPlaying ? Icons.pause : Icons.play_arrow)
                            : null,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _playSong(int index) async {
    currentSongIndex = index;
    final song = playlist[index];
    setState(() {
      isPlaying = true;
      position = Duration.zero;
      duration = Duration(seconds: song.durationSecond);
    });
    await _audioPlayer.stop();
    await _audioPlayer.play(UrlSource(song.songUrl));
  }

  Future<void> _nextSong() async {
    // Add this method to the _MusicScreenState class outside the build method
    if (playlist.isEmpty) return;
    final nextSongIndex = (currentSongIndex + 1) % playlist.length;
    // Calculate the index of the next song in the playlist and
    // used % this for loop
    await _playSong(nextSongIndex);
  }

  Future<void> _previousSong() async {
    final previousSongIndex = (currentSongIndex - 1) % playlist.length;
    // Calculate the index of the previous song in the playlist and
    // used % this for loop
    await _playSong(previousSongIndex);
  }

  Future<void> _pauseSong() async {
    await _audioPlayer.pause();
    setState(() {
      isPlaying = false;
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}
