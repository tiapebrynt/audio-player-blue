import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/audio_item.dart';

const primaryPink = Color(0xFF7DB7FF);
const softPink = Color(0xFFEFF7FF);
const textDark = Color(0xFF243447);
const bgColor = Color(0xFFFFFAFC);

class AudioCard extends StatelessWidget {
  final AudioItem audio;
  final VoidCallback onTap;

  const AudioCard({
    super.key,
    required this.audio,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(26),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(26),
            boxShadow: [
              BoxShadow(
                color: primaryPink.withOpacity(.08),
                blurRadius: 25,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              _buildThumbnail(),
              Expanded(
                child: _buildInfo(),
              ),
              _buildPlayButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThumbnail() {
    return Container(
      width: 110,
      height: 110,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.horizontal(
          left: Radius.circular(26),
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: audio.isLocal
              ? const [
                  Color.fromARGB(255, 160, 199, 240),
                  Color.fromARGB(255, 117, 163, 216),  
                ]
              : const [
                  Color.fromARGB(255, 157, 199, 238),
                  Color(0xFF7DB7FF),
                ],
        ),
      ),
      child: Center(
        child: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.25),
            shape: BoxShape.circle,
          ),
          child: Icon(
            audio.isLocal
                ? Icons.library_music_rounded
                : Icons.cloud_rounded,
            color: Colors.white,
            size: 28,
          ),
        ),
      ),
    );
  }

  Widget _buildInfo() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 14,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            audio.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.dmSans(
              color: textDark,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            audio.artist,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.dmSans(
              color: Colors.black54,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 10),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),
            decoration: BoxDecoration(
              color: softPink,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              audio.isLocal
                  ? "🎵 Local Audio"
                  : "🌐 Online Stream",
              style: GoogleFonts.dmSans(
                color: primaryPink,
                fontWeight: FontWeight.w600,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayButton() {
    return Padding(
      padding: const EdgeInsets.only(
        right: 16,
      ),
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [
              Color(0xFFBFE0FF),
              Color(0xFF7DB7FF),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: primaryPink.withOpacity(.25),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: const Icon(
          Icons.play_arrow_rounded,
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }
}