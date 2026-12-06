import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:moon_design/moon_design.dart';

import '../../../config/router/app_router.gr.dart';

enum BottomTab {
 
  homeee(
    icon: MoonIcons.generic_bookmark_24_regular,
    activeIcon: MoonIcons.generic_bookmark_24_regular,
    title: 'bible',
  ),
  bible(
    icon: MoonIcons.generic_heart_24_regular,
    activeIcon: MoonIcons.generic_heart_24_regular,
    title: 'favorite',
  ),
  events(
    icon: MoonIcons.time_calendar_success_24_regular,
    activeIcon: MoonIcons.time_calendar_success_24_regular,
    title: 'event',
  ),
  profile(
    icon: MoonIcons.generic_user_24_regular,
    activeIcon: MoonIcons.generic_user_24_regular,
    title: 'Profile',
  );

  const BottomTab({
    required this.icon,
    required this.title,
    required this.activeIcon,
    // this.isRoute = true,
  });

  final IconData icon;
  final IconData activeIcon;
  final String title;

  PageRouteInfo get route {
    switch (this) {
      case homeee:
        return HomeRoute();
      case bible:
        return const BibleRoute();
      case events:
        return const EventRoute();
    
      case profile:
        return ProfileRoute(userId: 0);
    }
  }
}
