import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class InstagramPost extends StatelessWidget {
  final String username;
  final String userAvatar;
  final String contentText;
  final String imageUrl;

  const InstagramPost({
    super.key,
    required this.username,
    required this.userAvatar,
    required this.contentText,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundImage: NetworkImage(userAvatar),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    username,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
                const Icon(Icons.more_horiz, size: 18),
              ],
            ),
          ),

          // Image
          Image.network(
            imageUrl,
            width: screenWidth,
            height: screenWidth,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                width: screenWidth,
                height: screenWidth,
                color: Colors.grey[200],
                child: const Center(child: CircularProgressIndicator()),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: screenWidth,
                height: screenWidth,
                color: Colors.grey[200],
                child: const Icon(Icons.broken_image, size: 50),
              );
            },
          ),

          // Action Buttons
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                const Icon(Icons.favorite_border, size: 24),
                const SizedBox(width: 12),
                const Icon(Icons.chat_bubble_outline, size: 24),
                const SizedBox(width: 12),
                const Icon(Icons.send, size: 24),
                const Spacer(),
                const Icon(Icons.bookmark_border, size: 24),
              ],
            ),
          ),

          // Likes
          const Padding(
            padding: EdgeInsets.only(left: 12, bottom: 4),
            child: Text(
              "1,234 likes",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),

          // Caption
          Padding(
            padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12),
            child: RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black, fontSize: 12),
                children: [
                  TextSpan(
                      text: "$username ",
                      style: const TextStyle(fontWeight: FontWeight.bold)
                  ),
                  TextSpan(text: contentText),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}