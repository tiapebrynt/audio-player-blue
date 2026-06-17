import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:just_audio/just_audio.dart';

import '../models/audio_item.dart';

const primaryPink = Color(0xFF7DB7FF);
const softPink = Color(0xFFEFF7FF);
const textDark = Color(0xFF243447);
const bgColor = Color(0xFFFFFAFC);

class AudioPlayerScreen extends StatefulWidget {
  final AudioItem audio;

  const AudioPlayerScreen({
    super.key,
    required this.audio,
  });

  @override
  State<AudioPlayerScreen> createState() => _AudioPlayerScreenState();
}

class _AudioPlayerScreenState extends State<AudioPlayerScreen> {
  final AudioPlayer _player = AudioPlayer();

  bool _isLoading = true;
  String? _errorMessage;

  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  @override
  void initState() {
    super.initState();
    _initializeAudio();
  }

  Future<void> _initializeAudio() async {
    try {
      if (widget.audio.isLocal) {
        await _player.setAsset(widget.audio.source);
      } else {
        await _player.setUrl(widget.audio.source);
      }

      _duration = _player.duration ?? Duration.zero;

      _player.positionStream.listen((position) {
        if (mounted) {
          setState(() {
            _position = position;
          });
        }
      });

      _player.durationStream.listen((duration) {
        if (mounted && duration != null) {
          setState(() {
            _duration = duration;
          });
        }
      });

      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = "Gagal memuat audio\n$e";
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  String format(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');

    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));

    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: bgColor,
        foregroundColor: textDark,
        title: Text(
          "Now Playing",
          style: GoogleFonts.dmSans(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: primaryPink,
              ),
            )
          : _errorMessage != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      _errorMessage!,
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        const SizedBox(height: 30),

                        Container(
                          width: 280,
                          height: 280,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(40),
                            gradient: const LinearGradient(
                              colors: [
                                Color.fromARGB(255, 170, 207, 252),
                                primaryPink,
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: primaryPink.withOpacity(.25),
                                blurRadius: 30,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.music_note_rounded,
                            size: 120,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 35),

                        Text(
                          widget.audio.title,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.dmSans(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: textDark,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          widget.audio.artist,
                          style: GoogleFonts.dmSans(
                            color: Colors.black54,
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(height: 30),

                        Slider(
                          activeColor: primaryPink,
                          inactiveColor: Colors.blue.shade100,
                          value: _position.inSeconds.toDouble(),
                          max: _duration.inSeconds.toDouble() == 0
                              ? 1
                              : _duration.inSeconds.toDouble(),
                          onChanged: (value) async {
                            await _player.seek(
                              Duration(seconds: value.toInt()),
                            );
                          },
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                format(_position),
                                style: GoogleFonts.dmSans(),
                              ),
                              Text(
                                format(_duration),
                                style: GoogleFonts.dmSans(),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        StreamBuilder<PlayerState>(
                          stream: _player.playerStateStream,
                          builder: (context, snapshot) {
                            final playing =
                                snapshot.data?.playing ?? false;

                            return Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.center,
                              children: [
                                IconButton(
                                  onPressed: () async {
                                    await _player.seekToPrevious();
                                  },
                                  icon: const Icon(
                                    Icons.skip_previous_rounded,
                                  ),
                                  iconSize: 45,
                                ),

                                const SizedBox(width: 10),

                                Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: primaryPink,
                                    boxShadow: [
                                      BoxShadow(
                                        color: primaryPink
                                            .withOpacity(.3),
                                        blurRadius: 20,
                                      ),
                                    ],
                                  ),
                                  child: IconButton(
                                    iconSize: 50,
                                    color: Colors.white,
                                    onPressed: () async {
                                      if (playing) {
                                        await _player.pause();
                                      } else {
                                        await _player.play();
                                      }
                                    },
                                    icon: Icon(
                                      playing
                                          ? Icons.pause_rounded
                                          : Icons.play_arrow_rounded,
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 10),

                                IconButton(
                                  onPressed: () async {
                                    await _player.seekToNext();
                                  },
                                  icon: const Icon(
                                    Icons.skip_next_rounded,
                                  ),
                                  iconSize: 45,
                                ),
                              ],
                            );
                          },
                        ),

                        const Spacer(),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: softPink,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            widget.audio.isLocal
                                ? "🎵 Local Audio"
                                : "🌐 Online Stream",
                            style: GoogleFonts.dmSans(
                              color: primaryPink,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
    );
  }
}