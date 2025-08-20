import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:psapp/core/router/navigation_config.dart';
import 'package:psapp/core/router/route_paths.dart';

class NavBarItem {
  final String label;
  final IconData icon;
  final String routePath;
  final String assetPath;

  NavBarItem({
    required this.label,
    required this.icon,
    required this.routePath,
    required this.assetPath,
  });
}

class ScaffoldNavBar extends ConsumerStatefulWidget {
  final StatefulNavigationShell shell;
  const ScaffoldNavBar({required this.shell, super.key});

  @override
  ConsumerState<ScaffoldNavBar> createState() => _ScaffoldNavBarState();
}

class _ScaffoldNavBarState extends ConsumerState<ScaffoldNavBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _popController;
  final List<Animation<double>> _itemPopAnimations = [];
  final List<Animation<double>> _itemFadeAnimations = [];
  final List<int> _animationOrder = [];
  bool _shouldShowNavBar = false;

  @override
  void initState() {
    super.initState();
    _popController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _animationOrder.addAll(List<int>.generate(3, (i) => i));
    _animationOrder.shuffle(math.Random());
    // Create pop and fade animations for each nav item
    for (int i = 0; i < 3; i++) {
      // Find when this item should animate based on random order
      final orderIndex = _animationOrder.indexOf(i);
      final startTime =
          orderIndex * 0.08; // 120ms between each pop start (overlapping)
      final popEndTime = math.min(
        startTime + 0.6,
        1.0,
      ); // Pop animation takes 900ms
      final fadeEndTime = math.min(
        startTime + 0.2,
        1.0,
      ); // Fade completes in 300ms (much quicker)

      // Pop animation with elastic overshoot
      _itemPopAnimations.add(
        CurvedAnimation(
          parent: _popController,
          curve: Interval(
            startTime,
            popEndTime,
            curve: const ElasticOutCurve(
              0.8,
            ), // Reduced overshoot (default is 0.4, lower = less overshoot)
          ),
        ),
      );

      // Quick fade animation
      _itemFadeAnimations.add(
        CurvedAnimation(
          parent: _popController,
          curve: Interval(
            startTime,
            fadeEndTime,
            curve: Curves.easeOut, // Simple ease out for fade
          ),
        ),
      );
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkNavBarVisibility();
    });
  }

  void _checkNavBarVisibility() {
    final isHomeScreen =
        widget.shell.currentIndex == 0; // Show nav bar only on home screen
    if (!isHomeScreen && !_shouldShowNavBar) {
      _shouldShowNavBar = true;

      _createAnimationOrder();
    }
  }

  void _createAnimationOrder() {
    final tabs = _getVisibleTabs();
    final branchIndex = widget.shell.currentIndex;

    final _currentTabIndex = -1;

    final branchPaths = [
      RoutePaths.home, // 0
      RoutePaths.history, // 1
      RoutePaths.settings, // 2
    ];

    if (branchIndex >= 0 && branchIndex < tabs.length) {
      final currentPath = branchPaths[branchIndex];
      final currentTabIndex = tabs.indexWhere(
        (tab) => tab.routePath == currentPath,
      );
    }
    // clear animation order
    _animationOrder.clear();

    if (_currentTabIndex >= 0 && _currentTabIndex < tabs.length) {
      _animationOrder.add(_currentTabIndex);
    }

    final remainingIndicies =
        List<int>.generate(
            tabs.length,
            (i) => i,
          ).where((index) => index != _currentTabIndex).toList()
          ..shuffle(math.Random());
    _animationOrder.addAll(remainingIndicies);
  }

  List<NavBarItem> _getVisibleTabs() {
    final tabs = NavigationConfig.allNavItems.keys.toList();

    return tabs.map((tabKey) {
      final config = NavigationConfig.allNavItems[tabKey]!;
      return NavBarItem(
        label: config.label,
        icon: config.icon!,
        routePath: config.routePaths,
        assetPath: config.assetPath,
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: widget.shell.currentIndex,
        onDestinationSelected: (index) {
          widget.shell.goBranch(index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
