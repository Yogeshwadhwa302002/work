import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pwa/main.dart';

class DesktopView extends StatelessWidget {
  const DesktopView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff0d0d0d),
      body: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 1,
              child: Padding(
                padding: EdgeInsets.only(left: 5.0.w, top: 10.h),
                child: SideBar(),
              ),
            ),
            Expanded(flex: 5, child: DashBoardScreen()),
          ],
        ),
      ),
    );
  }
}

class Podcast {
  final String title;
  final String author;
  final int episodeCount;
  final String imagePath;
  final String category;

  Podcast({
    required this.title,
    required this.author,
    required this.episodeCount,
    required this.imagePath,
    required this.category,
  });
}

class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({Key? key}) : super(key: key);

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Podcast> allPodcasts = [
    Podcast(
      title: "Investing in Yourself",
      author: "Noah Davis",
      episodeCount: 16,
      imagePath: "assets/meeta.png",
      category: "Business",
    ),
    Podcast(
      title: "How Gadgets Are Changing Lives",
      author: "Jackson Brown",
      episodeCount: 10,
      imagePath: "assets/meeta.png",
      category: "Technology",
    ),
    Podcast(
      title: "Healthy Mindset Tips",
      author: "Liam Martinez",
      episodeCount: 12,
      imagePath: "assets/meeta.png",
      category: "Psychology",
    ),
    Podcast(
      title: "Startup Secrets",
      author: "Alex Johnson",
      episodeCount: 14,
      imagePath: "assets/meeta.png",
      category: "Business",
    ),
  ];

  String selectedCategory = "All";

  List<String> categories = ["All", "Business", "Technology", "Psychology"];

  List<Podcast> get filteredPodcasts {
    if (selectedCategory == "All") {
      return allPodcasts;
    }
    return allPodcasts
        .where((podcast) => podcast.category == selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 10.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(8.0.w),
              child: Row(
                children: [
                  Text(
                    "Trending podcast".toUpperCase(),
                    style: TextStyle(
                      color: Colors.white,
                      letterSpacing: 2,
                      fontSize: 19.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 580.w),
                  Text(
                    "Quick Search".toUpperCase(),
                    style: TextStyle(
                      color: Colors.white,
                      letterSpacing: 2,
                      fontSize: 19.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 4,
                  child: Column(
                    children: [
                      Container(
                        height: 550.h,
                        decoration: BoxDecoration(
                          color: const Color(0xff314eed),
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: 10.w,
                            top: 25.h,
                            right: 10.w,
                          ), // Added right padding
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(
                                          12.r,
                                        ),
                                        child: Container(
                                          width: 170.w,
                                          padding: EdgeInsets.symmetric(
                                            vertical: 10.h,
                                            horizontal: 10.w,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.white.withOpacity(
                                              0.2,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              30.r,
                                            ),
                                          ),
                                          child: Text(
                                            "People's favorites",
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 20.h),
                                      Text.rich(
                                        TextSpan(
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 30.sp,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          children: const [
                                            TextSpan(text: 'How we can \n'),
                                            TextSpan(text: 'save this \n'),
                                            TextSpan(text: 'world'),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),

                                  // Image Section
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12.r),
                                    child: Image.asset(
                                      "assets/two.png", // Make sure this image exists in assets and is declared in pubspec.yaml
                                      width: 270.w,
                                      height: 270.w,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 50,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: categories.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            final category = categories[index];
                            final isSelected = selectedCategory == category;

                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              curve: Curves.easeInOut,
                              child: ChoiceChip(
                                showCheckmark: false,
                                label: Text(
                                  category,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    color: isSelected
                                        ? Colors.black
                                        : Colors.white,
                                  ),
                                ),
                                selected: isSelected,
                                onSelected: (_) {
                                  setState(() {
                                    selectedCategory = category;
                                  });
                                },
                                selectedColor: Colors.white,
                                backgroundColor: const Color(0xFF2C2C2C),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      SizedBox(height: 20),
                      ListView.separated(
                        shrinkWrap: true,
                        itemCount: filteredPodcasts.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final podcast = filteredPodcasts[index];
                          return Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xff2C2C2C),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.asset(
                                    podcast.imagePath,
                                    height: 60,
                                    width: 60,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        podcast.title,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      // Text(
                                      //   "${podcast.author} • ${podcast.episodeCount} episodes",
                                      //   style: const TextStyle(
                                      //     color: Colors.white70,
                                      //     fontSize: 13,
                                      //   ),
                                      // ),
                                    ],
                                  ),
                                ),
                                const Icon(
                                  Icons.more_vert,
                                  color: Colors.white54,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 20.w),

                // Right Side Content (Search Field & Top Broadcasters)
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.all(25),
                          filled: true,
                          hintText: "Search Podcasts",
                          hintStyle: const TextStyle(color: Color(0xff404040)),
                          prefixIcon: const Padding(
                            padding: EdgeInsets.only(left: 18.0, right: 8.0),
                            child: Icon(Icons.search, color: Colors.white),
                          ),
                          fillColor: const Color(0xff1c1c1c),
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(30.r),
                          ),
                        ),
                        onChanged: (String text) {
                          // Handle input
                        },
                      ),
                      SizedBox(height: 50.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Top prodcaster".toUpperCase(),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17.sp,
                                letterSpacing: 2.0,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                // Handle "See All" tap
                              },
                              child: Text(
                                "See All",
                                style: TextStyle(
                                  color: const Color(0xfffcfcfc),
                                  fontSize: 14.sp,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 15.h),
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: 3,
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 10.h),
                        itemBuilder: (context, index) {
                          return _buildTopBroadcasterListItem(
                            imageUrl: "assets/pookie_gangster.jpg",
                            name: "Anna Johnson",
                            followers: "25k followers",
                          );
                        },
                      ),

                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 14.0.w,
                          vertical: 10.h,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 10.h),
                            Text(
                              "NOW PLAING",
                              style: TextStyle(
                                letterSpacing: 3.0,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontSize: 14.sp,
                              ),
                            ),
                            SizedBox(height: 20.h),
                            SizedBox(
                              width: double.infinity,
                              child: Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25.0.r),
                                ),
                                color: Color(0xff1c1c1c),
                                child: Padding(
                                  padding: EdgeInsets.all(
                                    16.0.w,
                                  ), // Increased padding for better spacing
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Row(
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              8.0.r,
                                            ),
                                            child: Image.asset(
                                              'assets/tw.png',
                                              width: 120.w, // Fixed width value
                                              height: 120
                                                  .h, // Fixed height value (made square for better appearance)
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          SizedBox(width: 16.0.w),
                                          Expanded(
                                            // Added Expanded to prevent overflow
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  "Psychological\napproaches to\nstress reduction",
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 16.0.sp,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: 8.0.h,
                                                ), // Fixed spacing
                                                Text(
                                                  "Liam Martinez",
                                                  style: TextStyle(
                                                    color: Color(0xff828282),
                                                    fontSize: 14.0.sp,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 20.0.h,
                                      ), // Space between content and audio player
                                      AudioPlayerWidget(
                                        currentTime: "24:32",
                                        totalTime: "34:00",
                                        progress: 0.72,
                                        onPlayPause: () {
                                          // Add your play/pause logic here
                                          print("Play/Pause pressed");
                                        },
                                        onPrevious: () {
                                          // Add your previous track logic here
                                          print("Previous pressed");
                                        },
                                        onNext: () {
                                          // Add your next track logic here
                                          print("Next pressed");
                                        },
                                        onShuffle: () {
                                          // Add your shuffle logic here
                                          print("Shuffle pressed");
                                        },
                                        onRepeat: () {
                                          // Add your repeat logic here
                                          print("Repeat pressed");
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to build a single Top Broadcaster list item
  Widget _buildTopBroadcasterListItem({
    required String imageUrl,
    required String name,
    required String followers,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          // Profile Avatar
          Container(
            width: 70.w,
            height: 70.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage(imageUrl),
                fit: BoxFit.cover,
              ),
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1.w,
              ),
            ),
          ),
          SizedBox(width: 16.w),

          // Name and Followers
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    overflow: TextOverflow.ellipsis,
                  ),
                  maxLines: 1,
                ),
                SizedBox(height: 4.h),
                Text(
                  followers,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 16.w),

          // Follow Button
          SizedBox(
            height: 36.h,
            child: ElevatedButton(
              onPressed: () {
                // Handle follow button tap
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.blue.shade300,
                backgroundColor: Color(0xff1c1c1c),
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.r),
                  side: BorderSide(color: Colors.blue.shade300, width: 1.w),
                ),
                elevation: 0,
              ),
              child: Text(
                "Follow",
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
