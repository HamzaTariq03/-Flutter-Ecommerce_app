import 'package:e_commerce/app_screen/app_home.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selecedIndex = 0;
  final List page = [AppHome(), Scaffold(), Scaffold(), Scaffold(), Scaffold()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        elevation: 0,
        backgroundColor: const Color.fromARGB(255, 245, 237, 237),
        unselectedItemColor: Colors.black38,
        selectedItemColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        currentIndex: selecedIndex,
        onTap: (value) {
          setState(() {});
          selecedIndex = value;
        },

        items: [
          BottomNavigationBarItem(icon: Icon(Iconsax.home), label: "home"),
          BottomNavigationBarItem(
            icon: Icon(Iconsax.search_normal),
            label: "search",
          ),
          BottomNavigationBarItem(
            icon: Icon(Iconsax.notification),
            label: "notification",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "profile",
          ),
        ],
      ),
      body: page[selecedIndex],
    );
  }
}
