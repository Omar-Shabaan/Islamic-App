// ignore_for_file: deprecated_member_use, no_leading_underscores_for_local_identifiers

import 'package:sakina/screens/categoriesScreen.dart';
import 'package:sakina/screens/HomePageScreen.dart';
import 'package:sakina/screens/qibla_screen.dart';
import 'package:sakina/screens/quran_index_screen.dart';
import 'package:sakina/screens/settingsScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_islamic_icons/flutter_islamic_icons.dart';

class Mainwrapper extends StatefulWidget {
  const Mainwrapper({super.key});

  @override
  State<Mainwrapper> createState() => _MainwrapperState();
}

class _MainwrapperState extends State<Mainwrapper> {
  int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    final List<Widget> _screen = [
      Homepagescreen(),
      const Categoriesscreen(),
      const QuranIndexScreen(),
      QiblaScreen(),
      Settingsscreen(),
    ];
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _screen),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (value) =>
                setState(() => _selectedIndex = value),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_rounded),
                label: 'الرئيسية',
              ),
              NavigationDestination(
                icon: Icon(FlutterIslamicIcons.prayer),
                label: 'أدعية و أذكار',
              ),
              NavigationDestination(
                icon: Icon(FlutterIslamicIcons.quran),
                label: 'القرآن الكريم',
              ),
              NavigationDestination(
                icon: Icon(FlutterIslamicIcons.qibla),
                label: 'القبلة',
              ),
              NavigationDestination(
                icon: Icon(Icons.settings_rounded),
                label: 'الاعدادات',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
