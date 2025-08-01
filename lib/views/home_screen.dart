import 'package:flutter/material.dart';
import 'package:my_project/widgets/drawer_widget.dart';
import 'package:my_project/widgets/expanded_widget.dart';
import 'package:my_project/widgets/material_banner_widget.dart';
import 'package:my_project/widgets/snack_bar_widget.dart';


class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<BottomNavigationBarItem> _items = [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(
      icon: Icon(Icons.account_balance_wallet_outlined),
      label: 'Accounts',
    ),
    BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Color(0xff0174BE),
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
          items: _items,
        ),
      ),
      drawer: DrawerWidget(),
      appBar: AppBar(
        title: const Text('This Is AppBar'),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Spacer(),
          SnackBarWidget(),
          SizedBox(
            height: 20,
          ),
          MaterialBannerWidget(),
          SizedBox(
            height: 20,
          ),
          ExpandedWidget(),
          Spacer(),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              Container(
                width: 300,
                height: 100,
                color: Colors.red,
                child: const Center(child: Text('Wrap 1')),
              ),
              Container(
                width: 300,
                height: 100,
                color: Colors.blue,
                child: const Center(child: Text('Wrap 2')),
              ),
              Container(
                width: 300,
                height: 100,
                color: Colors.green,
                child: const Center(child: Text('Wrap 3')),
              ),
            ],
          ),
          Spacer(),
        ],
      ),
    );
  }
}
