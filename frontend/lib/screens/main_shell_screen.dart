import 'package:flutter/material.dart';
import '../animations/app_motion.dart';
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
  int _previousIndex = 0;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _previousIndex = widget.initialIndex;
  }

  void _selectTab(int next) {
    if (next == _currentIndex) return;
    setState(() {
      _previousIndex = _currentIndex;
      _currentIndex = next;
    });
  }

  Widget _buildPage(int index) {
    switch (index) {
      case 0:
        return HomeScreen(
          key: const ValueKey('tab-home'),
          onOpenWalletTab: () => _selectTab(2),
        );
      case 1:
        return PredictionsScreen(
          key: const ValueKey('tab-predictions'),
          onExploreMarkets: () => _selectTab(0),
        );
      case 2:
        return const WalletScreen(key: ValueKey('tab-wallet'));
      case 3:
      default:
        return ProfileScreen(
          key: const ValueKey('tab-profile'),
          themeNotifier: widget.themeNotifier,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final slideDirection = _currentIndex >= _previousIndex ? 1.0 : -1.0;

    return Scaffold(
      body: AnimatedSwitcher(
        duration: AppMotion.normal,
        switchInCurve: AppMotion.snappy,
        switchOutCurve: Curves.easeIn,
        transitionBuilder: (child, anim) => FadeTransition(
          opacity: anim,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: Offset(0.08 * slideDirection, 0),
              end: Offset.zero,
            ).animate(anim),
            child: child,
          ),
        ),
        child: _buildPage(_currentIndex),
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _currentIndex,
        onTap: _selectTab,
      ),
    );
  }
}
