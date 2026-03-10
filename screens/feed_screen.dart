import 'package:flutter/material.dart';
import 'package:my_social_media_app/widgets/post_card.dart'; // <-- I-IMPORT ANG GINAWANG WIDGET

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'MySocialApp',
          style: TextStyle(
              fontFamily: 'Billabong',
              fontSize: 35,
              fontWeight: FontWeight.w500),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.send_outlined),
            onPressed: () {},
          ),
        ],
      ),
      // Papalitan natin ang dating body ng isang ListView
      body: ListView.builder(
        itemCount: 5, // Gagawa tayo ng 5 sample posts
        itemBuilder: (context, index) {
          // Para sa bawat item, ipapakita natin ang PostCard
          return const PostCard();
        },
      ),
    );
  }
}