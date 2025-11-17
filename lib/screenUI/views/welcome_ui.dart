import 'package:flutter/material.dart';
import 'package:flutter_money_tracking_app/screenUI/views/home_ui.dart';

class WelcomeUi extends StatefulWidget {
  const WelcomeUi({super.key});

  @override
  State<WelcomeUi> createState() => _WelcomeUiState();
}

class _WelcomeUiState extends State<WelcomeUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(
                      "assets/images/bk1.png",
                    ),
                    fit: BoxFit.cover),
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.width * 0.3,
                  ),
                  Image.asset(
                    'assets/images/man1.png',
                    fit: BoxFit.cover,
                  ),
                ],
              ),
            ),
            SizedBox(height: 5),
            Container(
              height: 2,
              margin: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    const Color.fromARGB(255, 178, 176, 176).withValues(alpha: 100),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            SizedBox(height: 30),
            Text(
              '       บันทึก\nรายรับรายจ่าย',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 11, 25, 133),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: SizedBox(
                width: double.infinity,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color.fromARGB(255, 79, 88, 187),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: Offset(0, 3), // changes position of shadow
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      // Add navigation or functionality here
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HomeUi(),
                        ),
                      );
                    },
                    child: Text(
                      'เริ่มต้นใช้งานแอปพลิเคชัน',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 11, 25, 133),
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
