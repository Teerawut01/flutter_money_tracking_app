// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:flutter_money_tracking_app/screenUI/views/Page/money_in.dart';
import 'package:flutter_money_tracking_app/screenUI/views/Page/money_out.dart';

import 'package:flutter_money_tracking_app/screenUI/views/Page/money_track.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeUi extends StatefulWidget {
  const HomeUi({super.key});

  @override
  State<HomeUi> createState() => _HomeUiState();
}

class _HomeUiState extends State<HomeUi> {
  int _selectedIndex = 1;

  List showPage = [MoneyIn(), MoneyTrack(), MoneyOut()];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    showPage[_selectedIndex];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: showPage[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedIconTheme: IconThemeData(size: 50),
        unselectedIconTheme: IconThemeData(size: 36),
        backgroundColor: Color.fromARGB(255, 11, 25, 133),
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.add_card),
            label: 'CashIn',
          ),
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.house),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.credit_card_off),
            label: 'CashOut',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.white,
        onTap: _onItemTapped,
      ),
    );
  }
}
