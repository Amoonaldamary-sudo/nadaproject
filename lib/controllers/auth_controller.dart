import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../views/home.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});
  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  bool isLogin = true; // للتنقل بين واجهة الدخول وإنشاء الحساب

  Future<void> _handleAuth() async {
    try {
      if (isLogin) {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
            email: _email.text.trim(), password: _password.text.trim());
      } else {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
            email: _email.text.trim(), password: _password.text.trim());
      }
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const Home()));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("خطأ: ${e.toString()}")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.all(30),
            decoration: BoxDecoration(color: Colors.blueGrey, borderRadius: BorderRadius.circular(20)),
            child: Column(
              children: [
                Text(isLogin ? "تسجيل الدخول" : "إنشاء حساب جديد",

                    style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                TextField(controller: _email, decoration: const InputDecoration(labelText: "Email", filled: true, fillColor: Colors.white)),
                const SizedBox(height: 10),
                TextField(controller: _password, obscureText: true, decoration: const InputDecoration(labelText: "Password", filled: true, fillColor: Colors.white)),
                const SizedBox(height: 20),
                ElevatedButton(onPressed: _handleAuth, child: Text(isLogin ? "Login" : "Sign Up")),
                TextButton(
                  onPressed: () => setState(() => isLogin = !isLogin),
                  child: Text(isLogin ? "لا تملك حساباً؟ سجل الآن" : "لديك حساب بالفعل؟ ادخل",

                      style: const TextStyle(color: Colors.white70)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}