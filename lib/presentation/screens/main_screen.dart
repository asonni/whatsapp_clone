import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

class MainScreen extends StatelessWidget {
  static const String path = '/main';
  final StatefulNavigationShell statefulNavigationShell;
  const MainScreen({super.key, required this.statefulNavigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: statefulNavigationShell,
      bottomNavigationBar: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            color: Colors.black.withAlpha(100),
            child: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.transparent,
              iconSize: 25,
              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.white.withAlpha(140),
              selectedLabelStyle: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              elevation: 0,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.add_circled),
                  activeIcon: Icon(CupertinoIcons.add_circled_solid),
                  label: 'Updates',
                ),
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.phone),
                  activeIcon: Icon(CupertinoIcons.phone_fill),
                  label: 'Calls',
                ),
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.group),
                  activeIcon: Icon(CupertinoIcons.group_solid),
                  label: 'Communities',
                ),
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.chat_bubble_2),
                  activeIcon: Icon(CupertinoIcons.chat_bubble_2_fill),
                  label: 'Chats',
                ),
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.settings),
                  activeIcon: Icon(CupertinoIcons.settings),
                  label: 'Settings',
                ),
              ],
              currentIndex: statefulNavigationShell.currentIndex,
              onTap: (index) {
                final isReselect =
                    index == statefulNavigationShell.currentIndex;
                statefulNavigationShell.goBranch(
                  index,
                  initialLocation: isReselect, // pop to root on reselect
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
