import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class WebTv extends StatefulWidget {
  const WebTv({super.key});

  @override
  State<WebTv> createState() => _WebTvState();
}

class _WebTvState extends State<WebTv> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();

    // Crée le controller avec les paramètres corrects
    _controller = YoutubePlayerController.fromVideoId(
      videoId: 'V4emfVp7mzE',
      autoPlay: true,
      params: const YoutubePlayerParams(showFullscreenButton: true),
    );
  }

  @override
  void dispose() {
    _controller.close(); // YoutubePlayerIFrame utilise close() au lieu de dispose()
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // AppBar personnalisée
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Web TV',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            // Player YouTube
            Expanded(
              child: YoutubePlayer(
                controller: _controller,
                aspectRatio: 16 / 9,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
