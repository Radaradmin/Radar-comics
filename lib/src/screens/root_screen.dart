import 'package:flutter/material.dart';

import '../theme/comic_theme.dart';
import 'artists_screen.dart';
import 'following_screen.dart';
import 'hot_screen.dart';
import 'radar_screen.dart';
import 'stores_screen.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int index = 0;

  final screens = const [
    RadarScreen(),
    HotScreen(),
    ArtistsScreen(),
    StoresScreen(),
    FollowingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          if (MediaQuery.sizeOf(context).width >= 900)
            _DesktopNav(
              index: index,
              onChanged: (value) => setState(() => index = value),
            ),
          Expanded(child: screens[index]),
        ],
      ),
      bottomNavigationBar: MediaQuery.sizeOf(context).width < 900
          ? BottomNavigationBar(
              currentIndex: index,
              selectedItemColor: ComicColors.red,
              unselectedItemColor: ComicColors.black,
              type: BottomNavigationBarType.fixed,
              onTap: (value) => setState(() => index = value),
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.radar), label: 'Radar'),
                BottomNavigationBarItem(icon: Icon(Icons.local_fire_department), label: 'Hot'),
                BottomNavigationBarItem(icon: Icon(Icons.brush), label: 'Artists'),
                BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Stores'),
                BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Following'),
              ],
            )
          : null,
    );
  }
}

class _DesktopNav extends StatelessWidget {
  const _DesktopNav({
    required this.index,
    required this.onChanged,
  });

  final int index;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final items = ['RADAR', 'HOT', 'ARTISTS', 'STORES', 'FOLLOWING'];
    return Container(
      width: 230,
      color: ComicColors.black,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'COMIC\nRADAR',
            style: TextStyle(
              color: ComicColors.yellow,
              fontWeight: FontWeight.w900,
              fontSize: 34,
              height: .9,
            ),
          ),
          const SizedBox(height: 28),
          for (var i = 0; i < items.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                onTap: () => onChanged(i),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: index == i ? ComicColors.red : const Color(0xFF222222),
                    border: Border.all(color: ComicColors.paper, width: 2),
                  ),
                  child: Text(
                    items[i],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
