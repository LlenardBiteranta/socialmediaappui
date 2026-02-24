class Post {
  final String username;
  final String userAvatar;
  final String contentText;
  final String? imageUrl; // For Instagram style
  final String? videoUrl; // For TikTok style
  final int postType; // 1 = Image, 2 = Video

  Post({
    required this.username,
    required this.userAvatar,
    required this.contentText,
    this.imageUrl,
    this.videoUrl,
    required this.postType,
  });
}