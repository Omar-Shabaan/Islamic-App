// ignore_for_file: no_leading_underscores_for_local_identifiers

import 'package:nor_al_eslam/constants/colors.dart';
import 'package:nor_al_eslam/screens/categoriesScreen.dart';
import 'package:nor_al_eslam/screens/homePageScreen.dart';
import 'package:nor_al_eslam/screens/qibla_screen.dart';
import 'package:nor_al_eslam/screens/quran_index_screen.dart';
import 'package:nor_al_eslam/screens/settingsScreen.dart';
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
      body: IndexedStack(
        index: _selectedIndex,
        children: _screen,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.primary,
        selectedItemColor: AppColors.accent,
        selectedIconTheme: IconThemeData(
          size: 30,
        ),
        unselectedItemColor: AppColors.textSecondary,
        showUnselectedLabels: true,
        showSelectedLabels: true,
        currentIndex: _selectedIndex,
        onTap: (value) {
          setState(() {
            _selectedIndex = value;
          });
        }, items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home,
            ),
            label: "الرئيسية",
            
          ),
          BottomNavigationBarItem(
            icon: Icon(
              FlutterIslamicIcons.prayer,
            ),
            label: "أدعية و أذكار",  
          ),
          BottomNavigationBarItem(
            icon: Icon(
              FlutterIslamicIcons.quran,
            ),
            label: "القرآن الكريم",  
          ),
          BottomNavigationBarItem(
            icon: Icon(
              FlutterIslamicIcons.qibla,
            ),
            label: "القبلة",  
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.settings,
            ),
            label: "الاعدادات",  
          ),
        ],
      ),
    );
  }
}
