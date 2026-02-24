import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/post.dart';
import '../widgets/instagram_post.dart';
import '../widgets/tiktok_post.dart';
import '../widgets/fusion_logo.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  List<Post> _posts = [];

  // Custom names for MyDay stories
  final List<String> _storyNames = [
    "cath",
    "yuso",
    "carl",
    "renz",
    "eunice",
    "ronald",
    "jomar",
    "rigor",
    "bea",
  ];

  // Custom avatars for stories
  final List<String> _storyAvatars = [
    "https://i.pravatar.cc/150?img=1",   // cath
    "https://i.pravatar.cc/150?img=2",   // yuso
    "https://i.pravatar.cc/150?img=3",   // carl
    "https://i.pravatar.cc/150?img=4",   // renz
    "https://i.pravatar.cc/150?img=5",   // eunice
    "https://i.pravatar.cc/150?img=6",   // ronald
    "https://i.pravatar.cc/150?img=7",   // jomar
    "https://i.pravatar.cc/150?img=8",   // rigor
    "https://i.pravatar.cc/150?img=9",   // bea
  ];

  @override
  void initState() {
    super.initState();
    _posts = _apiService.getPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // ===========================
            // APP BAR
            // ===========================
            _buildAppBar(),

            // ===========================
            // MYDAY (STORIES) - WITH CUSTOM NAMES
            // ===========================
            SizedBox(
              height: 95,
              child: _buildStoriesSection(),
            ),

            // ===========================
            // FEED (POSTS)
            // ===========================
            Expanded(
              child: _buildFeed(),
            ),

            // ===========================
            // BOTTOM NAVIGATION
            // ===========================
            _buildBottomNav(),
          ],
        ),
      ),
    );
  }

  // ===========================
  // APP BAR WIDGET
  // ===========================
  Widget _buildAppBar() {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          const FusionLogo(size: 32),
          const SizedBox(width: 10),
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [
                Color(0xFF833AB4),
                Color(0xFFFD1D1D),
                Color(0xFFF77737),
              ],
            ).createShader(bounds),
            child: const Text(
              "SocialTok",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add_box_outlined, color: Colors.white, size: 24),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.favorite_border, color: Colors.white, size: 24),
          ),
        ],
      ),
    );
  }

  // ===========================
  // STORIES SECTION WITH CUSTOM NAMES
  // ===========================
  Widget _buildStoriesSection() {
    return Container(
      color: Colors.black,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        itemCount: _storyNames.length + 1, // +1 for "MyDay"
        itemBuilder: (context, index) {
          if (index == 0) {
            return _buildYourStory();
          } else {
            // Get the name (index - 1 because 0 is MyDay)
            final nameIndex = index - 1;
            return _buildStoryItem(
              username: _storyNames[nameIndex],
              avatarUrl: _storyAvatars[nameIndex],
              hasStory: nameIndex % 2 == 0, // Some have story, some don't
            );
          }
        },
      ),
    );
  }

  Widget _buildYourStory() {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[900],
                ),
                child: const Icon(Icons.person, color: Colors.white, size: 30),
              ),
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(color: Colors.black, width: 2),
                ),
                child: const Icon(Icons.add, color: Colors.black, size: 12),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            "MyDay",
            style: TextStyle(color: Colors.white, fontSize: 10),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryItem({
    required String username,
    required String avatarUrl,
    required bool hasStory,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: hasStory ? const EdgeInsets.all(2.5) : const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: hasStory
                  ? const LinearGradient(
                colors: [Color(0xFF833AB4), Color(0xFFFD1D1D), Color(0xFFF77737)],
              )
                  : null,
              border: hasStory ? null : Border.all(color: Colors.grey, width: 1),
            ),
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: NetworkImage(avatarUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          SizedBox(
            width: 60,
            child: Text(
              username,
              style: const TextStyle(color: Colors.white, fontSize: 10),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // ===========================
  // FEED
  // ===========================
  Widget _buildFeed() {
    return Container(
      color: Colors.black,
      child: RefreshIndicator(
        onRefresh: () async {
          await Future.delayed(const Duration(seconds: 1));
        },
        child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: _posts.length,
          itemBuilder: (context, index) {
            final post = _posts[index];

            if (post.postType == 1) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: InstagramPost(
                  username: post.username,
                  userAvatar: post.userAvatar,
                  contentText: post.contentText,
                  imageUrl: post.imageUrl!,
                ),
              );
            } else {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: TikTokPost(
                  username: post.username,
                  contentText: post.contentText,
                  videoUrl: post.videoUrl!,
                ),
              );
            }
          },
        ),
      ),
    );
  }

  // ===========================
  // BOTTOM NAVIGATION
  // ===========================
  Widget _buildBottomNav() {
    return Container(
      height: 55,
      decoration: const BoxDecoration(
        color: Colors.black,
        border: Border(
          top: BorderSide(color: Colors.grey, width: 0.3),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavIcon(Icons.home, "Home"),
          _buildNavIcon(Icons.search, "Search"),
          _buildNavIcon(Icons.add_box, "Add"),
          _buildNavIcon(Icons.comment_bank_outlined, "Inbox"),
          _buildNavIcon(Icons.person, "Profile"),
        ],
      ),
    );
  }

  Widget _buildNavIcon(IconData icon, String label) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Icon(icon, color: Colors.white, size: 26),
      ),
    );
  }
}