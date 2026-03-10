import 'package:flutter/material.dart';

class PostCard extends StatefulWidget {
  const PostCard({super.key});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool _isLiked = false;
  bool _isSaved = false;
  int _likeCount = 1024;

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likeCount += _isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // ── FIX 1: POST HEADER — dapat nasa TAAS ng larawan ──
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
          child: Row(
            children: [
              // FIX 2: Tamang picsum URL — hindi Google Keep URL
              const CircleAvatar(
                radius: 16,
                backgroundImage: NetworkImage(
                  'https://picsum.photos/seed/cairyl/200/200',
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'cairyl_ela',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.more_vert),
                onPressed: () {},
              ),
            ],
          ),
        ),

        // ── POST IMAGE ──
        Image.network(
          'https://picsum.photos/seed/cairyl/600/600',
          fit: BoxFit.cover,
          width: double.infinity,
          height: 400,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(
              height: 400,
              color: Colors.grey[900],
              child: const Center(
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) => Container(
            height: 400,
            color: Colors.grey[900],
            child: const Icon(Icons.error, color: Colors.red),
          ),
        ),

        // ── ACTION BUTTONS ──
        Row(
          children: [
            // FIX 3: Animated like button
            IconButton(
              icon: Icon(
                _isLiked ? Icons.favorite : Icons.favorite_border,
                color: _isLiked ? Colors.red : null,
              ),
              onPressed: _toggleLike,
            ),
            IconButton(
              icon: const Icon(Icons.chat_bubble_outline),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.send_outlined),
              onPressed: () {},
            ),
            const Spacer(),
            // FIX 4: Animated save button
            IconButton(
              icon: Icon(
                _isSaved ? Icons.bookmark : Icons.bookmark_border,
                color: _isSaved ? Colors.yellow[700] : null,
              ),
              onPressed: () => setState(() => _isSaved = !_isSaved),
            ),
          ],
        ),

        // ── LIKES + CAPTION ──
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${_formatCount(_likeCount)} likes',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              RichText(
                text: const TextSpan(
                  style: TextStyle(color: Colors.white),
                  children: [
                    TextSpan(
                      text: 'cairyl_ela ',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(
                      text: 'Hello, this is my first post using Flutter!',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'View all 32 comments',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }

  String _formatCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(count % 1000 == 0 ? 0 : 1)}K';
    }
    return count.toString();
  }
}