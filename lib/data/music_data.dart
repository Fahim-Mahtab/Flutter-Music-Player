import '../model/music_model.dart';

class MusicData {
  static final List<Song> playlist = [
    Song(
      songName: "Song 1",
      artiestName: "Artist 1",
      songUrl: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3",
      durationSecond: 0, // optional fallback; actual duration comes from stream
      albumArt: '',
    ),
    Song(
      songName: "Song 2",
      artiestName: "Artist 2",
      songUrl: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3",
      durationSecond: 0,
      albumArt: '',
    ),
    Song(
      songName: "Song 3",
      artiestName: "Artist 3",
      songUrl: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3",
      durationSecond: 0,
      albumArt: '',
    ),
  ];
}
