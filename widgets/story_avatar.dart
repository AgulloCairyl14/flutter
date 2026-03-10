import 'package:flutter/material.dart';

class StoryAvatar extends StatelessWidget {
  final String username;
  final String imageUrl;

  const StoryAvatar({
    super.key,
    required this.username,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          // This stack is used to create the colored gradient border
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Colors.yellow, Colors.red, Colors.purple],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                  ),
                ),
              ),
              // White border to separate the image from the gradient
              const CircleAvatar(
                radius: 32,
                backgroundColor: Colors.black,
              ),
              // The actual user image
              CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage(imageUrl),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            username.length > 9 ? '${username.substring(0, 8)}...' : username,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}