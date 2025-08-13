import 'dart:io';
import 'dart:math';
import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:audioplayers/audioplayers.dart' hide PlayerState;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pwa/Screen/DesktopView.dart/Desktop_view.dart';
import 'package:pwa/Screen/mobil_view.dart/mobile_view.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'dart:ui';
import "package:pwa/Podcast.dart";

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(1440, 1024),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(debugShowCheckedModeBanner: false, home: child);
      },
      child: const ResponsiveHomePage(),
    );
  }
}

class ResponsiveHomePage extends StatelessWidget {
  const ResponsiveHomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      mobile: (_) => const MobileView(),
      desktop: (_) => const DesktopView(),
    );
  }
}

class Podcast {
  final String title;
  final String author;
  final int episodes;
  final String category;

  Podcast(this.title, this.author, this.episodes, this.category);
}

class SideBar extends StatefulWidget {
  const SideBar({super.key});

  @override
  State<SideBar> createState() => _SideBarState();
}

class _SideBarState extends State<SideBar> {
  String _selectedMenuItem = 'Discover';

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (BuildContext context, SizingInformation sizingInformation) {
        double drawerWidth;

        switch (sizingInformation.deviceScreenType) {
          case DeviceScreenType.mobile:
            drawerWidth = MediaQuery.of(context).size.width * 0.75;
            break;
          case DeviceScreenType.tablet:
            drawerWidth = MediaQuery.of(context).size.width * 0.35;
            break;
          case DeviceScreenType.desktop:
            drawerWidth = MediaQuery.of(context).size.width;
            break;
          default:
            drawerWidth = 250.0; // fallback
        }

        return SafeArea(
          child: Drawer(
            width: drawerWidth,
            backgroundColor: const Color(0xff1c1c1c),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 30.h),
                      CircleAvatar(
                        radius: 50,
                        backgroundImage: AssetImage(
                          "assets/pookie_gangster.jpg",
                        ),
                        backgroundColor: Color(0xffd2eaff),
                      ),
                      SizedBox(height: 20.h),
                      const Text(
                        "Ethan Anderson",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                      SizedBox(height: 3.h),
                      const Text(
                        "Aderson@gmail.com",
                        style: TextStyle(color: Color(0xff565656)),
                      ),
                    ],
                  ),
                  SizedBox(height: 15.h),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      MySection(
                        title: "MENU",
                        selected: _selectedMenuItem,
                        menuItems: [
                          {'label': 'Discover', 'icon': Icons.explore},
                          {'label': 'Trending', 'icon': Icons.flash_on},
                          {'label': 'Genre', 'icon': Icons.description},
                          {'label': 'Speaker', 'icon': Icons.mic},
                        ],
                        onSelect: (value) {
                          setState(() {
                            _selectedMenuItem = value;
                          });
                        },
                      ),
                      MySection(
                        title: "LIBRARY",
                        selected: _selectedMenuItem,
                        menuItems: [
                          {'label': 'Resent', 'icon': Icons.access_time},
                          {'label': 'Playlist', 'icon': Icons.play_circle},
                          {'label': 'Favorites', 'icon': Icons.favorite},
                        ],
                        onSelect: (value) {
                          setState(() {
                            _selectedMenuItem = value;
                          });
                        },
                      ),
                      MySection(
                        title: "CUSTOMIZE",
                        selected: _selectedMenuItem,
                        menuItems: [
                          {'label': 'New playlist', 'icon': Icons.playlist_add},
                          {'label': 'Downloads', 'icon': Icons.download},
                          {'label': 'Settings', 'icon': Icons.settings},
                        ],
                        onSelect: (value) {
                          setState(() {
                            _selectedMenuItem = value;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class MySection extends StatelessWidget {
  final String title;
  final String selected;
  final List<Map<String, dynamic>> menuItems;
  final ValueChanged<String> onSelect;

  const MySection({
    super.key,
    required this.title,
    required this.selected,
    required this.menuItems,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25.0, right: 10, top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: const TextStyle(color: Color(0xff7a7a7a), fontSize: 15),
          ),
          SizedBox(height: 12.h),
          ...menuItems.map((item) {
            final isSelected = selected == item['label'];
            return GestureDetector(
              onTap: () => onSelect(item['label'] as String),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: Row(
                  children: [
                    Icon(
                      item['icon'] as IconData,
                      size: 20,
                      color: isSelected
                          ? const Color(0xff3b82f6)
                          : Colors.white,
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      item['label'] as String,
                      style: TextStyle(
                        fontSize: 14,
                        color: isSelected
                            ? const Color(0xff3b82f6)
                            : Colors.white,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}

// Import the actual waveform widget you're using
// Example: import 'package:audio_waveforms/audio_waveforms.dart';

class AudioPlayerWidget extends StatefulWidget {
  final String currentTime;
  final String totalTime;
  final bool isPlaying;
  final VoidCallback? onPlayPause;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final VoidCallback? onShuffle;
  final VoidCallback? onRepeat;
  final double progress; // 0.0 to 1.0

  const AudioPlayerWidget({
    Key? key,
    this.currentTime = "24:32",
    this.totalTime = "34:00",
    this.isPlaying = false,
    this.onPlayPause,
    this.onPrevious,
    this.onNext,
    this.onShuffle,
    this.onRepeat,
    this.progress = 0.72, // Default to ~72% as shown in image
  }) : super(key: key);

  @override
  State<AudioPlayerWidget> createState() => _AudioPlayerWidgetState();
}

class _AudioPlayerWidgetState extends State<AudioPlayerWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Color(0xff1c1c1c),
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Waveform visualization
          _buildWaveform(),

          SizedBox(height: 16.0),

          // Time indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.currentTime,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                widget.totalTime,
                style: TextStyle(
                  color: Color(0xff828282),
                  fontSize: 14.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),

          SizedBox(height: 24.0),

          // Control buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Shuffle button
              IconButton(
                onPressed: widget.onShuffle,
                icon: Icon(Icons.shuffle, color: Colors.white, size: 24.0),
              ),

              // Previous button
              IconButton(
                onPressed: widget.onPrevious,
                icon: Icon(
                  Icons.skip_previous,
                  color: Colors.white,
                  size: 32.0,
                ),
              ),

              // Play/Pause button
              Container(
                width: 56.0,
                height: 56.0,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  onPressed: widget.onPlayPause,
                  icon: Icon(
                    widget.isPlaying ? Icons.pause : Icons.play_arrow,
                    color: Color(0xff1c1c1c),
                    size: 28.0,
                  ),
                ),
              ),

              // Next button
              IconButton(
                onPressed: widget.onNext,
                icon: Icon(Icons.skip_next, color: Colors.white, size: 32.0),
              ),

              // Repeat button
              IconButton(
                onPressed: widget.onRepeat,
                icon: Icon(Icons.repeat, color: Colors.white, size: 24.0),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWaveform() {
    return Container(
      height: 40.0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: List.generate(45, (index) {
          // Create varied heights for waveform effect
          double height = _getWaveformHeight(index);
          bool isActive = index / 45 <= widget.progress;

          return Container(
            width: 3.0,
            height: height,
            margin: EdgeInsets.symmetric(horizontal: 1.0),
            decoration: BoxDecoration(
              color: isActive ? Colors.white : Color(0xff404040),
              borderRadius: BorderRadius.circular(1.5),
            ),
          );
        }),
      ),
    );
  }

  double _getWaveformHeight(int index) {
    // Create a pseudo-random waveform pattern
    List<double> pattern = [
      8,
      12,
      16,
      20,
      24,
      28,
      32,
      28,
      24,
      20,
      16,
      12,
      8,
      10,
      14,
      18,
      22,
      26,
      30,
      26,
      22,
      18,
      14,
      10,
      6,
      8,
      12,
      16,
      20,
      24,
      28,
      32,
      36,
      32,
      28,
      24,
      20,
      16,
      12,
      8,
      6,
      10,
      14,
      18,
      22,
    ];

    return pattern[index % pattern.length];
  }
}

// Example usage widget
class AudioPlayerExample extends StatefulWidget {
  @override
  State<AudioPlayerExample> createState() => _AudioPlayerExampleState();
}

class _AudioPlayerExampleState extends State<AudioPlayerExample> {
  bool isPlaying = false;
  double progress = 0.72;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff000000),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: AudioPlayerWidget(
            currentTime: "24:32",
            totalTime: "34:00",
            isPlaying: isPlaying,
            progress: progress,
            onPlayPause: () {
              setState(() {
                isPlaying = !isPlaying;
              });
            },
            onPrevious: () {
              print("Previous track");
            },
            onNext: () {
              print("Next track");
            },
            onShuffle: () {
              print("Shuffle toggled");
            },
            onRepeat: () {
              print("Repeat toggled");
            },
          ),
        ),
      ),
    );
  }
}
