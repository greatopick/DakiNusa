import 'package:flutter/material.dart';
import 'package:dakinusa/pages/login_page.dart';
import 'package:dakinusa/pages/mountain_page.dart';
import 'package:dakinusa/pages/trip_page.dart';
import 'package:dakinusa/pages/sharecost_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget menuCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.green.shade100,
          child: Icon(
            icon,
            color: Colors.green.shade800,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F2),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: const BoxDecoration(
                  color: Color(0xFF2E7D32),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),

                child: const Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    SizedBox(height: 10),

                    Text(
                      "🏔️ DakiNusa",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      "Temukan Partner Pendakian\nKelola Open Trip dengan Mudah",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                ),

                child: Column(
                  children: [

                    menuCard(
                      icon: Icons.landscape,
                      title: "Data Gunung",
                      subtitle:
                          "Kelola data gunung pendakian",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const MountainPage(),
                          ),
                        );
                      },
                    ),

                    menuCard(
                      icon: Icons.hiking,
                      title: "Open Trip",
                      subtitle:
                          "Buat dan kelola open trip",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const TripPage(),
                          ),
                        );
                      },
                    ),

                    menuCard(
                      icon: Icons.attach_money,
                      title: "Share Cost",
                      subtitle:
                          "Hitung biaya patungan trip",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const ShareCostPage(),
                          ),
                        );
                      },
                    ),

                    menuCard(
                      icon: Icons.logout,
                      title: "Logout",
                      subtitle:
                          "Keluar dari aplikasi",
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const LoginPage(),
                          ),
                          (route) => false,
                        );
                      },
                    ),

                    const SizedBox(height: 25),

                    Card(
                      color: Colors.green.shade50,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(15),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.all(20),
                        child: Column(
                          children: [

                            Text(
                              "Info DakiNusa",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 10),

                            Text(
                              "Aplikasi pendakian untuk mencari teman pendakian, mengelola open trip, dan menghitung share cost perjalanan anda.",
                              textAlign:
                                  TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}