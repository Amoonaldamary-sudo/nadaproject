
import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:nada/controllers/auth_controller.dart';
import 'home.dart';     // الصفحة الرئيسية

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();


    // الانتظار لمدة 3 ثوانٍ ثم فحص حالة المستخدم
    Timer(const Duration(seconds: 3), () {
      _checkUserStatus();
    });
  }

  void _checkUserStatus() {
    // التحقق هل يوجد مستخدم مسجل حالياً في فيربيس؟
    User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      // إذا كان مسجل دخول، اذهب للرئيسية مباشرة
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Home()),
      );
    } else {


    Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (_) => const AuthPage()),);

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey, // غيرت اللون ليتناسب مع تصميمك الجديد
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // تأكدي أن الصورة موجودة في مجلد assets
            Image.asset(

              'assets/images/a.jpg',
              width: 150,
              height: 150,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 20),
            const Text(
              "مرحباً بك في سحابة ندى",
              style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold
              ),
            ),
            const SizedBox(height: 10),
            const CircularProgressIndicator(color: Colors.white), // مؤشر تحميل
          ],
        ),
      ),

    );
  }
}