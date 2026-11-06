import 'package:flutter/material.dart';

import '../app_state.dart';
import '../widgets/chrome.dart';
import 'home_screen.dart';
import 'menu_screen.dart';
import 'profile_screen.dart';
import 'rewards_screen.dart';
import 'stores_screen.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.app;
    const pages = [
      HomeScreen(),
      MenuScreen(),
      StoresScreen(),
      RewardsScreen(),
      ProfileScreen(),
    ];
    return AureliaBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(child: pages[state.tab]),
              if (state.tab == 0 || state.tab == 1) const BagPill(),
              const AureliaNav(),
            ],
          ),
        ),
      ),
    );
  }
}
