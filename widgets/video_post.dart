import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

// =====================
// DATA MODEL
// =====================
class VideoData {
  final String videoUrl;
  final String username;
  final String caption;
  final int likes;
  final int comments;

  const VideoData({
    required this.videoUrl,
    required this.username,
    required this.caption,
    this.likes = 0,
    this.comments = 0,
  });
}

// =====================
// SAMPLE VIDEO LIST — palitan ng sarili mong URLs
// =====================
final List<VideoData> sampleVideos = [
  VideoData(
    videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
    username: '@flutter_dev',
    caption: 'Beautiful butterfly 🦋 #Flutter #Nature',
    likes: 1200,
    comments: 45,
  ),
  VideoData(
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
    username: '@bunny_fan',
    caption: 'Big Buck Bunny is the best! 🐰 #Animation',
    likes: 3400,
    comments: 120,
  ),
  VideoData(
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
    username: '@dream_creator',
    caption: 'Elephants Dream 🐘 #OpenSource #Film',
    likes: 890,
    comments: 30,
  ),
];

// =====================
// MAIN FEED SCREEN — PageView para sa TikTok-style scrolling
// =====================
class VideoFeedScreen extends StatelessWidget {
  const VideoFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        scrollDirection: Axis.vertical, // Pataas-pababa na scroll tulad ng TikTok
        itemCount: sampleVideos.length,
        itemBuilder: (context, index) {
          return VideoPost(videoData: sampleVideos[index]);
        },
      ),
    );
  }
}

// =====================
// VIDEO POST WIDGET
// =====================
class VideoPost extends StatefulWidget {
  final VideoData videoData;

  const VideoPost({super.key, required this.videoData});

  @override
  State<VideoPost> createState() => _VideoPostState();
}

class _VideoPostState extends State<VideoPost> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController; // Nullable — hindi pa ready agad
  bool _isInitialized = false; // FIX: Track kung ready na ang video
  bool _isLiked = false;
  late int _likeCount;

  @override
  void initState() {
    super.initState();
    _likeCount = widget.videoData.likes;
    _initializeVideo(); // FIX: Kailangan i-await ang initialization
  }

  // FIX: Proper async initialization — kailangan ito bago gamitin ang Chewie
  Future<void> _initializeVideo() async {
    _videoPlayerController = VideoPlayerController.networkUrl(
      Uri.parse(widget.videoData.videoUrl),
    );

    try {
      await _videoPlayerController.initialize(); // FIX: I-await ito!

      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController,
        autoPlay: true,
        looping: true,
        showControls: false,
        aspectRatio: _videoPlayerController.value.aspectRatio,
      );

      if (mounted) {
        setState(() {
          _isInitialized = true; // FIX: I-update ang state pagkatapos mag-load
        });
      }
    } catch (e) {
      debugPrint('Error initializing video: $e');
    }
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likeCount += _isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // ── VIDEO or LOADING ──
        _isInitialized && _chewieController != null
            ? Chewie(controller: _chewieController!)
            : const Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),

        // ── GRADIENT para mabasa ang text ──
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black54],
                stops: [0.6, 1.0],
              ),
            ),
          ),
        ),

        // ── USERNAME + CAPTION (kaliwa, ibaba) ──
        Positioned(
          bottom: 80,
          left: 15,
          right: 80,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.videoData.username,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.videoData.caption,
                style: const TextStyle(color: Colors.white, fontSize: 14),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),

        // ── ACTION BUTTONS (kanan, ibaba) ──
        Positioned(
          bottom: 80,
          right: 10,
          child: Column(
            children: [
              // Like button
              _ActionButton(
                icon: _isLiked ? Icons.favorite : Icons.favorite_border,
                label: _formatCount(_likeCount),
                color: _isLiked ? Colors.red : Colors.white,
                onTap: _toggleLike,
              ),
              const SizedBox(height: 20),
              // Comment button
              _ActionButton(
                icon: Icons.comment_outlined,
                label: _formatCount(widget.videoData.comments),
                color: Colors.white,
                onTap: () {},
              ),
              const SizedBox(height: 20),
              // Share button
              _ActionButton(
                icon: Icons.share_outlined,
                label: 'Share',
                color: Colors.white,
                onTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatCount(int count) {
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }
}

// =====================
// REUSABLE ACTION BUTTON
// =====================
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }
}