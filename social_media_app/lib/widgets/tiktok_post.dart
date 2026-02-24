import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../theme/app_theme.dart';

class TikTokPost extends StatefulWidget {
  final String username;
  final String contentText;
  final String videoUrl;

  const TikTokPost({
    super.key,
    required this.username,
    required this.contentText,
    required this.videoUrl,
  });

  @override
  State<TikTokPost> createState() => _TikTokPostState();
}

class _TikTokPostState extends State<TikTokPost> {
  late VideoPlayerController _controller;
  bool _isPlaying = false;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      ..initialize().then((_) {
        setState(() {
          _isInitialized = true;
        });
        _controller.setLooping(true);
      }).catchError((error) {
        debugPrint("Video Error: $error");
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlay() {
    if (_isPlaying) {
      _controller.pause();
    } else {
      _controller.play();
    }
    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      // Use LayoutBuilder for flexible sizing
      constraints: const BoxConstraints(
        minHeight: 400,
        maxHeight: 700,
      ),
      child: AspectRatio(
        aspectRatio: 9 / 16,
        child: Container(
          color: AppTheme.tiktokBlack,
          child: Stack(
            children: [
              // Video Player
              Center(
                child: _isInitialized && _controller.value.isInitialized
                    ? VideoPlayer(_controller)
                    : Container(
                  color: Colors.black,
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(color: AppTheme.tiktokCyan),
                      SizedBox(height: 8),
                      Text("Loading...", style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ),
              ),

              // Tap to Play/Pause
              Positioned.fill(
                child: GestureDetector(
                  onTap: _togglePlay,
                  child: Container(color: Colors.transparent),
                ),
              ),

              // Play Button Overlay
              if (!_isPlaying)
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.black45,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.play_arrow, color: Colors.white, size: 40),
                  ),
                ),

              // Text Overlay (Bottom Left)
              Positioned(
                bottom: 15,
                left: 12,
                right: 60,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "@${widget.username}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.contentText,
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              // Side Icons (Right)
              Positioned(
                right: 8,
                bottom: 15,
                child: Column(
                  children: [
                    _buildSideIcon(Icons.favorite, "125K"),
                    const SizedBox(height: 16),
                    _buildSideIcon(Icons.comment, "1.2K"),
                    const SizedBox(height: 16),
                    _buildSideIcon(Icons.share, "Share"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSideIcon(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 32),
        const SizedBox(height: 3),
        Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 11),
        ),
      ],
    );
  }
}