import 'package:flutter/material.dart';
import 'package:psapp/core/router/route_paths.dart';

class NavigationItemConfig{
  final String tabIndex;
  final String routePaths;
  final String label;
  final IconData? icon;
  final IconData? activeIcon;
  final String assetPath;
  const NavigationItemConfig({
    required this.tabIndex,
    required this.routePaths,
    required this.label,
    this.icon,
    this.activeIcon,
    required this.assetPath,
  });

  NavigationItemConfig copyWith({
    String? tabIndex,
    String? routePaths,
    String? label,
    IconData? icon,
    IconData? activeIcon,
    String? assetPath,
  }) {
    return NavigationItemConfig(
      tabIndex: tabIndex ?? this.tabIndex,
      routePaths: routePaths ?? this.routePaths,
      label: label ?? this.label,
      icon: icon ?? this.icon,
      activeIcon: activeIcon ?? this.activeIcon,
      assetPath: assetPath ?? this.assetPath,
    );
  }
}

class NavigationConfig {

  static const Map<String, NavigationItemConfig> allNavItems = {
    'home': NavigationItemConfig(
      tabIndex: '0',
      routePaths: RoutePaths.home,
      label: 'Home',
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
      assetPath: 'assets/icons/home.svg',
    ),
    'history': NavigationItemConfig(
      tabIndex: '1',
      routePaths: RoutePaths.history,
      label: 'History',
      icon: Icons.history_outlined,
      activeIcon: Icons.history,
      assetPath: 'assets/icons/history.svg',
    ),
    'settings': NavigationItemConfig(
      tabIndex: '2',
      routePaths: RoutePaths.settings,
      label: 'Settings',
      icon: Icons.settings_outlined,
      activeIcon: Icons.settings,
      assetPath: 'assets/icons/settings.svg',
    ),  
  };

  

}