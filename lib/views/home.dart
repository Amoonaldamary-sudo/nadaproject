import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:nada/addFile.dart';
import 'package:nada/controllers/auth_controller.dart';
import '../page2.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          "Drive",
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      // ===== Drawer =====
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              child: Row(
                children: [
                  Image.network(
                    "https://upload.wikimedia.org/wikipedia/commons/d/da/Google_Drive_logo.png",
                    height: 40,
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "Drive",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),

            // ✅ الأولوية → Page2
            _drawerItem(
              context,
              Icons.access_time,
              "الأولوية",
              onTap: () {
                Navigator.pop(context); // إغلاق الـ Drawer
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Page2()),
                );
              },
            ),

            _drawerItem(context, Icons.folder, "ملفاتي"),
            _drawerItem(context, Icons.computer, "أجهزة الكمبيوتر"),
            _drawerItem(context, Icons.people_alt_outlined, "مشارَك معي"),

            const Divider(),

            _drawerItem(context, Icons.schedule, "الحديثة"),
            _drawerItem(context, Icons.star_border, "المميزة بنجمة"),
            _drawerItem(context, Icons.delete_outline, "المهملات"),

            const Divider(),

            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("تسجيل الخروج"),
              onTap: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const AuthPage()),
                );
              },
            ),
          ],
        ),
      ),

      // ===== Files =====
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection('files')
            .where('userId', isEqualTo: user?.uid)
            .snapshots(),
        builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          var docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, i) => ListTile(
              leading: const Icon(Icons.insert_drive_file, color: Colors.blue),
              title: Text(docs[i]['name']),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => docs[i].reference.delete(),
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const Addfile()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }

  // ===== Drawer Item =====
  Widget _drawerItem(
      BuildContext context,
      IconData icon,
      String title, {
        VoidCallback? onTap,
      }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: onTap,
    );
  }
}
