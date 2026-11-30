import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  static const Color background = Color(0xFF000C18);
  static const Color surface = Color(0xFF001529);
  static const Color accent = Color(0xFF2472C8);
  static const Color text = Color(0xFFD6E4F0);
  static const Color muted = Color(0xFF6688AA);
  static const Color border = Color(0xFF123456);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text(
          "Profil Saya",
          style: TextStyle(color: text),
        ),
        centerTitle: true,
        backgroundColor: background,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 10),

            const CircleAvatar(
            radius: 50,
            backgroundColor: accent,
            backgroundImage: const AssetImage('assets/images/profile.jpg'),
            child: const SizedBox(),
          ),

            const SizedBox(height: 24),

            const Divider(color: border),
            const SizedBox(height: 10),

            Card(
            color: surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: border),
            ),
            child: const Column(
              children: [
                ListTile(
                  leading: Icon(Icons.person_outline, color: accent),
                  title: Text("Nama Lengkap", style: TextStyle(color: muted)),
                  subtitle: Text("Favian Alden Sulistyo",
                      style: TextStyle(color: text)),
                ),

                Divider(color: border, height: 1),

                ListTile(
                  leading: Icon(Icons.code, color: accent),
                  title: Text("Github", style: TextStyle(color: muted)),
                  subtitle: Text("@Veeyan", style: TextStyle(color: text)),
                ),

                Divider(color: border, height: 1),

                ListTile(
                  leading: Icon(Icons.school_outlined, color: accent),
                  title: Text("Kelas", style: TextStyle(color: muted)),
                  subtitle: Text("11 PPLG 2",
                  style: TextStyle(color: text)),
                ),

                Divider(color: border, height: 1),

                ListTile(
                  leading: Icon(Icons.numbers, color: accent),
                  title: Text("Nomor Absen", style: TextStyle(color: muted)),
                  subtitle: Text("13",
                      style: TextStyle(color: text)),
                ),
              ],
            ),
          ),

            const SizedBox(height: 10),
            const Divider(color: border),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}