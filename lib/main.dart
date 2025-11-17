import 'package:flutter/material.dart';
import 'package:flutter_money_tracking_app/screenUI/splash_screen_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  await Supabase.initialize(
    url: 'https://oyosmillhdepfyzpmfyr.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im95b3NtaWxsaGRlcGZ5enBtZnlyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjMyOTk0MjEsImV4cCI6MjA3ODg3NTQyMX0.K8vB8oAM6G3BCiasBkaklrnalzHU-QqGASC1KRqO6u8',
  );

  runApp(MoneyTracking());
}

class MoneyTracking extends StatefulWidget {
  const MoneyTracking({super.key});

  @override
  State<MoneyTracking> createState() => _MoneyTrackingState();
}

class _MoneyTrackingState extends State<MoneyTracking> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashScreenUi(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.kanitTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
    );
  }
}
