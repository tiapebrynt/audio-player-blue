class AudioItem {
  final String title;
  final String artist;
  final String source;
  final bool isLocal;

  const AudioItem({
    required this.title,
    required this.artist,
    required this.source,
    required this.isLocal,
  });
}

final List<AudioItem> localAudios = [
  AudioItem(
    title: "Audio 1",
    artist: "Local Audio",
    source: "assets/audio/audio1.mp3",
    isLocal: true,
  ),
  AudioItem(
    title: "Audio 2",
    artist: "Local Audio",
    source: "assets/audio/audio2.mp3",
    isLocal: true,
  ),
  AudioItem(
    title: "Audio 3",
    artist: "Local Audio",
    source: "assets/audio/audio3.mp3",
    isLocal: true,
  ),
  AudioItem(
    title: "Audio 4",
    artist: "Local Audio",
    source: "assets/audio/audio4.mp3",
    isLocal: true,
  ),
];

final List<AudioItem> onlineAudios = [
  AudioItem(
    title: "Sample Audio",
    artist: "Internet Stream",
    source:
        "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3",
    isLocal: false,
  ),
];