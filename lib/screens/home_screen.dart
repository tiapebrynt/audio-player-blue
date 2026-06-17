import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/audio_item.dart';
import '../../widgets/audio_card.dart';
import 'audio_player_screen.dart';
import 'url_input_screen.dart';

const primaryPink = Color(0xFF7DB7FF);
const softPink = Color(0xFFEFF7FF);
const textDark = Color(0xFF243447);
const bgColor = Color(0xFFFFFAFC);

class AudioHomeScreen extends StatefulWidget {
  const AudioHomeScreen({super.key});

  @override
  State<AudioHomeScreen> createState() => _AudioHomeScreenState();
}

class _AudioHomeScreenState extends State<AudioHomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _openAudio(AudioItem audio) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AudioPlayerScreen(audio: audio),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primaryPink,
        foregroundColor: Colors.white,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AudioUrlInputScreen(),
            ),
          );
        },
        icon: const Icon(Icons.music_note_rounded),
        label: const Text("Add Audio"),
      ),

      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildTabs(),
            const SizedBox(height: 12),

            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _LocalTab(
                    onAudioTap: _openAudio,
                  ),
                  _OnlineTab(
                    onAudioTap: _openAudio,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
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
                  size: 34,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Bloom Audio 🎵",
                      style: GoogleFonts.dmSans(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: textDark,
                      ),
                    ),
                    Text(
                      "Listen to your favorite music",
                      style: GoogleFonts.dmSans(
                        color: Colors.black54,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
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
                  "Audio Collection",
                  style: GoogleFonts.dmSans(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  "Play local and online audio instantly",
                  style: GoogleFonts.dmSans(
                    color: Colors.white.withOpacity(.9),
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 18),

                Row(
                  children: [
                    _statCard(
                      "${localAudios.length}",
                      "Local",
                    ),
                    const SizedBox(width: 12),
                    _statCard(
                      "${onlineAudios.length}",
                      "Online",
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statCard(String number, String title) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.18),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(
              number,
              style: GoogleFonts.dmSans(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            Text(
              title,
              style: GoogleFonts.dmSans(
                color: Colors.white70,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 8,
      ),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 170, 207, 252),
        borderRadius: BorderRadius.circular(35),
      ),
      child: TabBar(
        controller: _tabController,
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,

        indicator: BoxDecoration(
          color: primaryPink,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: primaryPink.withOpacity(.25),
              blurRadius: 15,
              offset: const Offset(0, 6),
            ),
          ],
        ),

        labelColor: Colors.white,
        unselectedLabelColor: Colors.black54,

        labelStyle: GoogleFonts.dmSans(
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),

        tabs: const [
          Tab(
            height: 72,
            icon: Icon(Icons.folder_rounded),
            text: "Local",
          ),
          Tab(
            height: 72,
            icon: Icon(Icons.wifi_rounded),
            text: "Online",
          ),
        ],
      ),
    );
  }
}

class _LocalTab extends StatelessWidget {
  final Function(AudioItem) onAudioTap;

  const _LocalTab({
    required this.onAudioTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
      itemCount: localAudios.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: AudioCard(
            audio: localAudios[index],
            onTap: () => onAudioTap(localAudios[index]),
          ),
        );
      },
    );
  }
}

class _OnlineTab extends StatelessWidget {
  final Function(AudioItem) onAudioTap;

  const _OnlineTab({
    required this.onAudioTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.only(bottom: 18),
          decoration: BoxDecoration(
            color: softPink,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.headphones_rounded,
                color: primaryPink,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  "Enjoy online audio streaming with a stable internet connection.",
                  style: GoogleFonts.dmSans(
                    color: textDark,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ),

        ...onlineAudios.map(
          (audio) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: AudioCard(
              audio: audio,
              onTap: () => onAudioTap(audio),
            ),
          ),
        ),
      ],
    );
  }
}