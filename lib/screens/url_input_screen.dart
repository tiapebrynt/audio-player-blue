import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/audio_item.dart';
import 'audio_player_screen.dart';

const primaryPink = Color(0xFF7DB7FF);
const softPink = Color(0xFFEFF7FF);
const textDark = Color(0xFF243447);
const bgColor = Color(0xFFFFFAFC);

class AudioUrlInputScreen extends StatefulWidget {
  const AudioUrlInputScreen({super.key});

  @override
  State<AudioUrlInputScreen> createState() => _AudioUrlInputScreenState();
}

class _AudioUrlInputScreenState extends State<AudioUrlInputScreen> {
  final _urlController = TextEditingController();
  final _titleController = TextEditingController();

  bool _isValidUrl = false;

  final List<Map<String, String>> _samples = [
    {
      'title': 'SoundHelix Song 1',
      'url':
          'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
    },
    {
      'title': 'SoundHelix Song 2',
      'url':
          'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
    },
  ];

  @override
  void dispose() {
    _urlController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  void _validate(String value) {
    final uri = Uri.tryParse(value);

    setState(() {
      _isValidUrl =
          uri != null &&
          (uri.scheme == "http" || uri.scheme == "https");
    });
  }

  void _playAudio() {
    if (!_isValidUrl) return;

    final audio = AudioItem(
      title: _titleController.text.isEmpty
          ? "Bloom Audio"
          : _titleController.text,
      artist: "Online Stream",
      source: _urlController.text,
      isLocal: false,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AudioPlayerScreen(audio: audio),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required IconData icon,
    String? hint,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      labelText: label,
      suffixIcon: suffixIcon,
      prefixIcon: Icon(
        icon,
        color: primaryPink,
      ),
      filled: true,
      fillColor: Colors.white,

      labelStyle: GoogleFonts.dmSans(
        color: Colors.black54,
      ),

      hintStyle: GoogleFonts.dmSans(
        color: Colors.black38,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide(
          color: Colors.blue.shade100,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(
          color: primaryPink,
          width: 2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,

      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        foregroundColor: textDark,
        title: Text(
          "Add Audio URL 🎵",
          style: GoogleFonts.dmSans(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: const LinearGradient(
                  colors: [
                    Color.fromARGB(255, 170, 207, 252),
                    primaryPink,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: primaryPink.withOpacity(.25),
                    blurRadius: 25,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Stream Any Audio 🎧",
                    style: GoogleFonts.dmSans(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Paste a direct MP3 URL and start listening instantly.",
                    style: GoogleFonts.dmSans(
                      color: Colors.white.withOpacity(.9),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Text(
              "Audio Title",
              style: GoogleFonts.dmSans(
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: _titleController,
              decoration: _inputDecoration(
                label: "Optional title",
                icon: Icons.music_note_rounded,
              ),
            ),

            const SizedBox(height: 18),

            Text(
              "Audio URL",
              style: GoogleFonts.dmSans(
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: _urlController,
              onChanged: _validate,
              decoration: _inputDecoration(
                label: "Audio URL",
                hint: "https://example.com/song.mp3",
                icon: Icons.link_rounded,
                suffixIcon: _isValidUrl
                    ? const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                      )
                    : null,
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: _isValidUrl ? _playAudio : null,
                icon: const Icon(Icons.headphones_rounded),
                label: Text(
                  "Play Audio",
                  style: GoogleFonts.dmSans(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryPink,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.blue.shade100,
                  disabledForegroundColor: Colors.blue.shade200,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 32),

            Text(
              "Sample Audio URLs 🎵",
              style: GoogleFonts.dmSans(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ),

            const SizedBox(height: 14),

            ..._samples.map(
              (sample) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(22),
                  onTap: () {
                    _urlController.text = sample['url']!;
                    _titleController.text = sample['title']!;
                    _validate(sample['url']!);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: primaryPink.withOpacity(.06),
                          blurRadius: 15,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: const LinearGradient(
                              colors: [
                                Color.fromARGB(255, 170, 207, 252),
                                primaryPink,
                              ],
                            ),
                          ),
                          child: const Icon(
                            Icons.music_note_rounded,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(width: 14),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                sample['title']!,
                                style: GoogleFonts.dmSans(
                                  fontWeight: FontWeight.bold,
                                  color: textDark,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                sample['url']!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.dmSans(
                                  color: Colors.black45,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: primaryPink,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}