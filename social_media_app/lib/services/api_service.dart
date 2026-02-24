import '../models/post.dart';

class ApiService {
  // Simulating an API Call with FUN video memes and images
  List<Post> getPosts() {
    return [
      // ===========================
      // POST 1: IMAGE (Instagram)
      // ===========================
      Post(
        username: "travel_life",
        userAvatar: "https://i.pravatar.cc/150?img=1",
        contentText: "Just a sample image post! #SocialApp #Activity",
        imageUrl: "https://picsum.photos/400/600",
        postType: 1,
      ),

      // ===========================
      // POST 2: VIDEO (TikTok) - FUNNY
      // ===========================
      Post(
        username: "meme_lord",
        userAvatar: "https://i.pravatar.cc/150?img=2",
        contentText: "When you try to be cool but... 😂 #Fail #Funny",
        videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4",
        postType: 2,
      ),

      // ===========================
      // POST 3: IMAGE (Instagram)
      // ===========================
      Post(
        username: "foodie_heaven",
        userAvatar: "https://i.pravatar.cc/150?img=3",
        contentText: "Delicious food today! 🍕🍔 #FoodBlog",
        imageUrl: "https://picsum.photos/400/500",
        postType: 1,
      ),

      // ===========================
      // POST 4: VIDEO (TikTok) - FUNNY
      // ===========================
      Post(
        username: "prank_master",
        userAvatar: "https://i.pravatar.cc/150?img=4",
        contentText: "Wait for it... 😱 #Prank #EpicFail",
        videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4",
        postType: 2,
      ),

      // ===========================
      // POST 5: IMAGE (Instagram)
      // ===========================
      Post(
        username: "nature_lover",
        userAvatar: "https://i.pravatar.cc/150?img=5",
        contentText: "Beautiful sunset 🌅 #Nature #Peace",
        imageUrl: "https://picsum.photos/400/700",
        postType: 1,
      ),

      // ===========================
      // POST 6: VIDEO (TikTok) - FUNNY
      // ===========================
      Post(
        username: "dance_king",
        userAvatar: "https://i.pravatar.cc/150?img=6",
        contentText: "My dance moves are 🔥💃🕺 #DanceChallenge",
        videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4",
        postType: 2,
      ),

      // ===========================
      // POST 7: IMAGE (Instagram)
      // ===========================
      Post(
        username: "fitness_guru",
        userAvatar: "https://i.pravatar.cc/150?img=7",
        contentText: "Morning workout complete! 💪 #Fitness #Health",
        imageUrl: "https://picsum.photos/400/550",
        postType: 1,
      ),

      // ===========================
      // POST 8: VIDEO (TikTok) - FUNNY PET
      // ===========================
      Post(
        username: "pet_humor",
        userAvatar: "https://i.pravatar.cc/150?img=8",
        contentText: "My cat when I say bath time 🐱😹 #Pets #Funny",
        videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4",
        postType: 2,
      ),

      // ===========================
      // POST 9: IMAGE (Instagram)
      // ===========================
      Post(
        username: "fashion_style",
        userAvatar: "https://i.pravatar.cc/150?img=9",
        contentText: "New outfit for the day! 👗👠 #Fashion #Style",
        imageUrl: "https://picsum.photos/400/650",
        postType: 1,
      ),

      // ===========================
      // POST 10: VIDEO (TikTok) - FUNNY
      // ===========================
      Post(
        username: "relatable_memes",
        userAvatar: "https://i.pravatar.cc/150?img=10",
        contentText: "Monday morning be like... ☕😴 #Relatable #Memes",
        videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4",
        postType: 2,
      ),

      // ===========================
      // POST 11: IMAGE (Instagram)
      // ===========================
      Post(
        username: "tech_geek",
        userAvatar: "https://i.pravatar.cc/150?img=11",
        contentText: "New gadget unboxing! 📱💻 #Tech #Gadgets",
        imageUrl: "https://picsum.photos/400/450",
        postType: 1,
      ),

      // ===========================
      // POST 12: VIDEO (TikTok) - ACTION
      // ===========================
      Post(
        username: "action_hero",
        userAvatar: "https://i.pravatar.cc/150?img=12",
        contentText: "Epic stunt! 🎬🔥 #Action #Stunts",
        videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/TearsOfSteel.mp4",
        postType: 2,
      ),

      // ===========================
      // POST 13: VIDEO (TikTok) - FUNNY
      // ===========================
      Post(
        username: "comedy_central",
        userAvatar: "https://i.pravatar.cc/150?img=13",
        contentText: "When mom says we're out of pizza... 🍕😢 #Comedy #Funny",
        videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4",
        postType: 2,
      ),

      // ===========================
      // POST 14: IMAGE (Instagram)
      // ===========================
      Post(
        username: "travel_diaries",
        userAvatar: "https://i.pravatar.cc/150?img=14",
        contentText: "Exploring new places! ✈️🌍 #Travel #Adventure",
        imageUrl: "https://picsum.photos/400/600",
        postType: 1,
      ),

      // ===========================
      // POST 15: VIDEO (TikTok) - FUNNY
      // ===========================
      Post(
        username: "sketch_comedy",
        userAvatar: "https://i.pravatar.cc/150?img=15",
        contentText: "POV: You forgot your lines on stage 😂🎭 #Sketch #Comedy",
        videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
        postType: 2,
      ),

      // ===========================
      // POST 16: VIDEO (TikTok) - FUNNY
      // ===========================
      Post(
        username: "baby_humor",
        userAvatar: "https://i.pravatar.cc/150?img=16",
        contentText: "Baby's first time seeing snow ❄️👶 #Baby #Cute",
        videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
        postType: 2,
      ),

      // ===========================
      // POST 17: IMAGE (Instagram)
      // ===========================
      Post(
        username: "art_gallery",
        userAvatar: "https://i.pravatar.cc/150?img=17",
        contentText: "My latest artwork! 🎨✨ #Art #Creative",
        imageUrl: "https://picsum.photos/400/500",
        postType: 1,
      ),

      // ===========================
      // POST 18: VIDEO (TikTok) - FUNNY
      // ===========================
      Post(
        username: "fail_compilation",
        userAvatar: "https://i.pravatar.cc/150?img=18",
        contentText: "Best fails of the week! 📹😅 #Fails #Compilation",
        videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/SubaruOutbackOnStreetAndDirt.mp4",
        postType: 2,
      ),

      // ===========================
      // POST 19: IMAGE (Instagram)
      // ===========================
      Post(
        username: "car_enthusiast",
        userAvatar: "https://i.pravatar.cc/150?img=19",
        contentText: "Dream car! 🚗💨 #Cars #Automotive",
        imageUrl: "https://picsum.photos/400/700",
        postType: 1,
      ),

      // ===========================
      // POST 20: VIDEO (TikTok) - FUNNY
      // ===========================
      Post(
        username: "office_humor",
        userAvatar: "https://i.pravatar.cc/150?img=20",
        contentText: "When the boss says 'quick meeting' 😅📅 #Office #WorkLife",
        videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/VolkswagenGTIReview.mp4",
        postType: 2,
      ),
    ];
  }
}