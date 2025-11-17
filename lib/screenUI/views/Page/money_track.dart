import 'package:flutter/material.dart';

import 'package:flutter_money_tracking_app/Models/supabase_class.dart';

// import 'package:flutter_money_tracking_app/main.dart';

import 'package:flutter_money_tracking_app/services/supabase_services.dart';

import 'package:intl/intl.dart';

class MoneyTrack extends StatefulWidget {
  const MoneyTrack({super.key});

  @override
  State<MoneyTrack> createState() => _MoneyTrackState();
}

class _MoneyTrackState extends State<MoneyTrack> {
  final Supabase_Services supabase_services = Supabase_Services();

  double in_money = 0.0;
  double out_money = 0.0;

  //สร้างตัวแปรเพื่อเก็บค่าข้อมูลที่ดึงมาจากตาราง todo_tb

  late Future<List<MoneyTrackingC>> MoneyTrackMap;

  List<MoneyTrackingC> moneyShowData = [];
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

  void _calculateTotals(List<MoneyTrackingC> data) {
    double tempIn = 0.0;
    double tempOut = 0.0;

    for (var item in data) {
      // ใช้ Null Check เพื่อความปลอดภัย
      final double moneyAmount = item.money_io ?? 0.0;
      final int moneyType = item.type_io ?? 0;

      if (moneyType == 1) {
        // รายรับ
        tempIn += moneyAmount;
      } else if (moneyType == 2) {
        // รายจ่าย
        tempOut += moneyAmount;
      }
    }

    // อัปเดต State (ใช้ setState ที่นี่เพื่ออัปเดต Header)
    setState(() {
      in_money = tempIn;
      out_money = tempOut;
    });
  }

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

  @override
  void initState() {
    // TODO: implement initState

    getDataSupabase();

    super.initState();
  }

  List<IconData> vIcon = [
    Icons.arrow_downward,
    Icons.arrow_downward,
    Icons.arrow_upward,
  ];

  final List<Color> vColor = [
    const Color.fromARGB(255, 0, 198, 79),
    const Color.fromARGB(255, 0, 198, 79),
    const Color.fromARGB(255, 255, 4, 4),
  ];

  @override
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
              image: new DecorationImage(
                image: AssetImage(
                  "assets/images/bk2.png",
                ),
                fit: BoxFit.fitWidth,
                alignment: AlignmentGeometry.topCenter,
              ),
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
                    // color: Colors.amber,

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
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.04,
          ),
          Text(
            'เงินเข้า/เงินออก',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 25,
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.02),
          Divider(),
          Expanded(
            child: FutureBuilder<List<MoneyTrackingC>>(
              future: MoneyTrackMap,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text('พบปัญหาการโหลดข้อมูล กรุณาลองใหม่อีกครั้ง'),
                  );
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(
                    child: Text('ไม่พบปัญหาในฐานข้อมูล'),
                  );
                }

                final MoneyShowData = snapshot.data!;
                return ListView.separated(
                  itemCount: MoneyShowData.length,
                  separatorBuilder: (context, index) => Divider(),
                  itemBuilder: (context, index) {
                    return ListTile(
                      onTap: () {},
                      leading: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(100),
                        child: Container(
                          width: 50,
                          height: 50,
                          color: vColor[MoneyShowData[index].type_io!.bitLength],
                          child: Icon(
                            vIcon[MoneyShowData[index].type_io!.bitLength],
                            color: Colors.white,
                          ),
                        ),
                      ),
                      title: Text(
                        MoneyShowData[index].title_io!,
                        style: TextStyle(fontSize: 20),
                      ),
                      subtitle: Text(
                        '${MoneyShowData[index].created_at?.day.toString() ?? 'N/A'}'
                        '${l_mouth[MoneyShowData[index].created_at!.month - 1]}'
                        '${MoneyShowData[index].created_at != null ? ((MoneyShowData[index].created_at!.year + 543).toString()) : 'N/A'}',
                        style: TextStyle(color: Colors.grey),
                      ),
                      trailing: Text(
                        formatter.format(
                          MoneyShowData[index].money_io!.toDouble(),
                        ),
                        style: TextStyle(
                          color: vColor[MoneyShowData[index].type_io!.bitLength],
                          fontSize: 20,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
