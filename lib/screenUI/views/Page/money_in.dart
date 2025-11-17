// ignore_for_file: non_constant_identifier_names, override_on_non_overriding_member, annotate_overrides, unnecessary_new

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_money_tracking_app/services/supabase_services.dart';
import 'package:flutter_money_tracking_app/Models/supabase_class.dart';
import 'package:intl/intl.dart';

class MoneyIn extends StatefulWidget {
  const MoneyIn({super.key});

  @override
  State<MoneyIn> createState() => _MoneyInState();
}

class _MoneyInState extends State<MoneyIn> {
  TextEditingController detailMoneyController = TextEditingController();
  TextEditingController MoneyController = TextEditingController();

  final Supabase_Services supabase_services = Supabase_Services();
  late Future<List<MoneyTrackingC>> MoneyTrackMap;
  List<MoneyTrackingC> moneyShowData = [];

  double in_money = 0.0;
  double out_money = 0.0;

  final Supabase_Services supabaseC = Supabase_Services();
  void getDataSupabase() async {
    // 💡 เปลี่ยนให้ await ข้อมูล และทำการคำนวณยอดรวม
    MoneyTrackMap = supabase_services.getMoneyTracking(context);

    // เมื่อ Future โหลดเสร็จแล้ว (จะทำใน initState)
    MoneyTrackMap.then((data) {
      setState(() {
        moneyShowData = data;
        _calculateTotals(data); // 💡 เรียกคำนวณยอดรวมทันที
      });
    });
  }

  void Showsnackbar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Color.fromARGB(255, 255, 4, 4),
        content: Text(
          msg,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
          ),
        ),
      ),
    );
  }

  void ShowsnackbarRed(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Color.fromARGB(255, 255, 4, 4),
        content: Text(
          msg,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
          ),
        ),
      ),
    );
  }

  void ShowsnackbarGreen(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Color.fromARGB(255, 0, 198, 79),
        content: Text(
          msg,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
          ),
        ),
      ),
    );
  }

  void initState() {
    // TODO: implement initState

    getDataSupabase();

    super.initState();
  }

  void _calculateTotals(List<MoneyTrackingC> data) {
    double tempIn = 0.0;
    double tempOut = 0.0;

    for (var item in data) {
      // ใช้ Null Check เพื่อความปลอดภัย
      final double moneyAmount = item.money_io ?? 0.0;
      final int moneyType = item.type_io ?? 0;

      if (moneyType == 1) {
        tempIn += moneyAmount;
      } else if (moneyType == 2) {
        tempOut += moneyAmount;
      }
    }

    setState(() {
      in_money = tempIn;
      out_money = tempOut;
    });
  }

  @override
  List l_mouth = [
    'มกราคม',
    'กุมภาพันธ์',
    'มีนาคม',
    'เมษายน',
    'พฤษภาคม',
    'มิถุนายน',
    'กรกฎาคม',
    'สิงหาคม',
    'กันยายน',
    'ตุลาคม',
    'พฤศจิกายน',
    'ธันวาคม',
  ];
  final DateTime nowDatetime = DateTime.now();
  Widget build(BuildContext context) {
    final formatter = NumberFormat('###,###,###,##0.00', 'en_US');
    final double balance = in_money - out_money;
    return Scaffold(
      body: Column(
        children: [
          Container(
            alignment: Alignment.topCenter,
            width: MediaQuery.of(context).size.width * 1,
            decoration: new BoxDecoration(
              image: new DecorationImage(image: AssetImage("assets/images/bk2.png"), fit: BoxFit.fitWidth, alignment: AlignmentGeometry.topCenter),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.03,
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    left: 25,
                    right: 25,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Firstname lastname',
                        style: TextStyle(fontSize: 25, color: Colors.white),
                      ),
                      ClipOval(
                        child: Image.asset(
                          'assets/images/dev.jpg',
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.015),
                Padding(
                  padding: const EdgeInsets.only(
                    left: 25,
                    right: 25,
                  ),
                  child: Container(
                    width: MediaQuery.of(context).size.width * 1,
                    height: MediaQuery.of(context).size.height * 0.25,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        colors: [
                          Color.fromARGB(255, 11, 25, 133),
                          Color.fromARGB(255, 3, 136, 209),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                        children: [
                          Text('ยอดเงินคงเหลือ', style: TextStyle(fontSize: 20, color: Colors.white)),
                          // 💡 แสดงผลยอดคงเหลือ
                          Text(
                            formatter.format(balance),
                            style: TextStyle(fontSize: 30, color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.05,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadiusGeometry.circular(100),
                                    child: Container(
                                      width: 30,
                                      height: 30,
                                      color: Color.fromARGB(153, 243, 248, 248),
                                      child: Icon(
                                        Icons.arrow_downward_sharp,
                                        color: Color.fromARGB(255, 12, 208, 25),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Text(
                                    'ยอกเงินเข้ารวม',
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Color.fromARGB(153, 208, 229, 228),
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    'ยอดเงินออกรวม',
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Color.fromARGB(153, 208, 229, 228),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  ClipRRect(
                                    borderRadius: BorderRadiusGeometry.circular(100),
                                    child: Container(
                                      width: 30,
                                      height: 30,
                                      color: Color.fromARGB(153, 243, 248, 248),
                                      child: Icon(
                                        Icons.arrow_upward_sharp,
                                        color: Color.fromARGB(255, 169, 29, 29),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    formatter.format(in_money),
                                    style: TextStyle(
                                      fontSize: 25,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    formatter.format(out_money),
                                    style: TextStyle(
                                      fontSize: 25,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.05,
                ),
                Text(
                  'วันที่ ${nowDatetime.day} ${l_mouth[nowDatetime.month - 1]} ${nowDatetime.year + 543}',
                  style: TextStyle(fontSize: 36),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.03,
                ),
                Text(
                  'เงินเข้า',
                  style: TextStyle(fontSize: 25),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.03,
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    left: 40,
                    right: 40,
                  ),
                  child: TextField(
                    controller: detailMoneyController,
                    decoration: InputDecoration(
                      hint: Text(
                        'DETAIL',
                        style: TextStyle(color: Colors.grey),
                      ),
                      focusColor: Color.fromARGB(255, 42, 124, 118),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide(color: Color.fromARGB(255, 42, 124, 118), width: 2.0),
                      ),
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: Text(
                        'รายการเงินเข้า',
                        style: TextStyle(color: const Color.fromARGB(255, 109, 109, 109), fontSize: 20),
                      ),
                      enabled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide(color: Color.fromARGB(255, 42, 124, 118), width: 2.0),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.03,
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    left: 40,
                    right: 40,
                  ),
                  child: TextField(
                    controller: MoneyController,
                    keyboardType: TextInputType.number,
                    inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      hint: Text(
                        '0.00',
                        style: TextStyle(color: Colors.grey),
                      ),
                      focusColor: Color.fromARGB(255, 42, 124, 118),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide(color: Color.fromARGB(255, 42, 124, 118), width: 2.0),
                      ),
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: Text(
                        'จำนวนเงิน',
                        style: TextStyle(color: const Color.fromARGB(255, 109, 109, 109), fontSize: 20),
                      ),
                      enabled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide(color: Color.fromARGB(255, 42, 124, 118), width: 2.0),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.05,
                ),
                InkWell(
                  onTap: () async {
                    if (detailMoneyController.text.isEmpty) {
                      Showsnackbar('กรุณาป้อนรายการเงินเข้า....');
                    } else if (MoneyController.text.isEmpty) {
                      Showsnackbar('กรุณาป้อนจำนวนเงิน....');
                    } else {
                      //เอาข้อมูลที่ป้อนส่งไปยัง Supabase Services โดยผ่าน เมธอด addTodo ที่ Supabase Services
                      //1.แพ็คข้อมูลก่อนส่งไปยัง Supabase

                      MoneyTrackingC MoneyTracking = MoneyTrackingC(
                        title_io: detailMoneyController.text,
                        money_io: double.tryParse(MoneyController.text),
                        type_io: 1,
                      );
                      //2.เอาข้อมูลที่แพ็คส่งไปยัง Supabase  ผ่าน เมธอด Addtodo
                      bool result = await supabase_services.addMoneyorOut(MoneyTracking);
                      if (result == true) {
                        ShowsnackbarGreen('บันทึกรายการสำเร็จ....');
                        detailMoneyController.clear();
                        MoneyController.clear();
                        getDataSupabase();
                      } else {
                        ShowsnackbarRed('บันทึกรายการไม่สำเร็จ....');
                      }
                    }
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.8,
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      gradient: LinearGradient(
                        colors: [
                          Color.fromARGB(255, 11, 25, 133),
                          Color.fromARGB(255, 3, 136, 209),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Align(
                      alignment: AlignmentGeometry.center,
                      child: Text(
                        'บันทึกเงินเข้า',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
