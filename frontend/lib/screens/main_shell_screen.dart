import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'predictions_screen.dart';
import 'profile_screen.dart';
import 'wallet_screen.dart';

class MainShellScreen extends StatefulWidget {
  final int initialIndex;
  final ValueNotifier<ThemeMode>? themeNotifier;

  const MainShellScreen({
    super.key,
    this.initialIndex = 0,
    this.themeNotifier,
  });

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        onOpenWalletTab: () => setState(() => _currentIndex = 2),
      ),
      PredictionsScreen(
        onExploreMarkets: () => setState(() => _currentIndex = 0),
      ),
      const WalletScreen(),
      ProfileScreen(themeNotifier: widget.themeNotifier),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}
