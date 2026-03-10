import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

// =====================
// DATA MODEL
// =====================
class ReelData {
  final String videoUrl;
  final String username;
  final String caption;
  final String songTitle;
  final int likes;
  final int comments;
  final int shares;

  const ReelData({
    required this.videoUrl,
    required this.username,
    required this.caption,
    required this.songTitle,
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
  });
}

// =====================
// SAMPLE DATA
// =====================
final List<ReelData> sampleReels = [
  ReelData(
    videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
    username: '@cairyl_ela',
    caption: 'Beautiful butterfly 🦋 #Flutter #Nature #Coding',
    songTitle: '♪ Original Sound - cairyl_ela',
    likes: 12400,
    comments: 345,
    shares: 210,
  ),
  ReelData(
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
    username: '@bunny_fan',
    caption: 'Big Buck Bunny is the best! 🐰 #Animation #OpenSource',
    songTitle: '♪ Bunny Theme Song',
    likes: 34000,
    comments: 1200,
    shares: 870,
  ),
  ReelData(
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
    username: '@dream_creator',
    caption: 'Elephants Dream 🐘 #Film #Art #Creative',
    songTitle: '♪ Dream Sequence - dream_creator',
    likes: 8900,
    comments: 300,
    shares: 150,
  ),
];

// =====================
// REELS SCREEN
// =====================
class ReelsScreen extends StatefulWidget {
  const ReelsScreen({super.key});

  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Reels',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.camera_alt_outlined, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: sampleReels.length,
        onPageChanged: (index) => setState(() => _currentPage = index),
        itemBuilder: (context, index) {
          return ReelItem(
            reel: sampleReels[index],
            isActive: index == _currentPage,
          );
        },
      ),
    );
  }
}

// =====================
// SINGLE REEL ITEM
// =====================
class ReelItem extends StatefulWidget {
  final ReelData reel;
  final bool isActive;

  const ReelItem({super.key, required this.reel, required this.isActive});

  @override
  State<ReelItem> createState() => _ReelItemState();
}

class _ReelItemState extends State<ReelItem> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;
  bool _isLiked = false;
  bool _isMuted = false;
  late int _likeCount;

  @override
  void initState() {
    super.initState();
    _likeCount = widget.reel.likes;
    _initVideo();
  }

  Future<void> _initVideo() async {
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.reel.videoUrl),
    );
    try {
      await _controller.initialize();
      _controller.setLooping(true);
      if (widget.isActive) _controller.play();
      if (mounted) setState(() => _isInitialized = true);
    } catch (e) {
      debugPrint('Video init error: $e');
    }
  }

  @override
  void didUpdateWidget(ReelItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_isInitialized) return;
    widget.isActive ? _controller.play() : _controller.pause();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleLike() => setState(() {
    _isLiked = !_isLiked;
    _likeCount += _isLiked ? 1 : -1;
  });

  void _toggleMute() {
    setState(() => _isMuted = !_isMuted);
    _controller.setVolume(_isMuted ? 0 : 1);
  }

  void _togglePlayPause() {
    setState(() {
      _controller.value.isPlaying ? _controller.pause() : _controller.play();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _togglePlayPause,
      child: Stack(
        fit: StackFit.expand,
        children: [

          // ── VIDEO or LOADER ──
          _isInitialized
              ? FittedBox(
            fit: BoxFit.cover,
            clipBehavior: Clip.hardEdge,
            child: SizedBox(
              width: _controller.value.size.width,
              height: _controller.value.size.height,
              child: VideoPlayer(_controller),
            ),
          )
              : Container(
            color: const Color(0xFF111111),
            child: const Center(
              child: CircularProgressIndicator(color: Colors.white),
            ),
          ),

          // ── GRADIENT OVERLAY ──
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black87],
                  stops: [0.45, 1.0],
                ),
              ),
            ),
          ),

          // ── PAUSE ICON ──
          if (_isInitialized && !_controller.value.isPlaying)
            const Center(
              child: Icon(
                Icons.play_arrow_rounded,
                color: Colors.white70,
                size: 80,
              ),
            ),

          // ── MUTE BUTTON ──
          Positioned(
            top: 100,
            right: 12,
            child: GestureDetector(
              onTap: _toggleMute,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: Colors.black45,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _isMuted ? Icons.volume_off : Icons.volume_up,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),

          // ── USERNAME + CAPTION + SONG (bottom left) ──
          Positioned(
            bottom: 80,
            left: 12,
            right: 80,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.reel.username,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  widget.reel.caption,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.music_note, color: Colors.white, size: 14),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        widget.reel.songTitle,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ── RIGHT SIDE BUTTONS ──
          Positioned(
            bottom: 80,
            right: 10,
            child: Column(
              children: [
                // Profile avatar + follow
                Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.bottomCenter,
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundImage: NetworkImage(
                        'https://picsum.photos/seed/${widget.reel.username}/200/200',
                      ),
                    ),
                    Positioned(
                      bottom: -10,
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Like
                _SideButton(
                  icon: _isLiked ? Icons.favorite : Icons.favorite_border,
                  label: _formatCount(_likeCount),
                  color: _isLiked ? Colors.red : Colors.white,
                  onTap: _toggleLike,
                ),
                const SizedBox(height: 20),

                // Comment
                _SideButton(
                  icon: Icons.chat_bubble_outline,
                  label: _formatCount(widget.reel.comments),
                  color: Colors.white,
                  onTap: () {},
                ),
                const SizedBox(height: 20),

                // Share
                _SideButton(
                  icon: Icons.send_outlined,
                  label: _formatCount(widget.reel.shares),
                  color: Colors.white,
                  onTap: () {},
                ),
                const SizedBox(height: 20),

                // More
                _SideButton(
                  icon: Icons.more_horiz,
                  label: '',
                  color: Colors.white,
                  onTap: () {},
                ),
              ],
            ),
          ),

          // ── PROGRESS BAR ──
          if (_isInitialized)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: VideoProgressIndicator(
                _controller,
                allowScrubbing: true,
                colors: const VideoProgressColors(
                  playedColor: Colors.white,
                  bufferedColor: Colors.white38,
                  backgroundColor: Colors.white12,
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }
}

// =====================
// SIDE BUTTON
// =====================
class _SideButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _SideButton({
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
          Icon(icon, color: color, size: 30),
          if (label.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ],
        ],
      ),
    );
  }
}