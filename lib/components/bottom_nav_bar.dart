import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class MyBottomNavBar extends StatelessWidget{
  void Function(int)? onTabChange;
  MyBottomNavBar({super.key, required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: GNav(
          color: Colors.pink[300],
            activeColor: Colors.pink.shade700,
            tabActiveBorder: Border.all(color: Colors.pink.shade100),
            tabBackgroundColor: Colors.pink.shade100,
            mainAxisAlignment: MainAxisAlignment.center,
            tabBorderRadius: 8,
            gap: 8,
            onTabChange: (value) => onTabChange!(value),
            tabs: const[
              GButton(
                icon: Icons.home,
                text: 'Shop',
              ),
              GButton(
                icon: Icons.shopping_bag_rounded,
                text: 'Cart',
              ),
            ]
        ),
      ),
    );
  }

}