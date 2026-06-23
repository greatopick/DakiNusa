import 'package:flutter/material.dart';
import 'package:dakinusa/services/database_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() =>
      _RegisterPageState();
}

class _RegisterPageState
    extends State<RegisterPage> {

  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  void registerUser() async {

    String name = nameController.text;
    String email = emailController.text;
    String password = passwordController.text;

    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Semua field wajib diisi",
          ),
        ),
      );

      return;
    }

    await DatabaseService.insertUser(
      name,
      email,
      password,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Registrasi berhasil",
        ),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          const Color(0xFFF5F7F2),

      body: SingleChildScrollView(
        child: Column(
          children: [

            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(
                top: 80,
                bottom: 40,
              ),

              decoration: const BoxDecoration(
                color: Color(0xFF2E7D32),
                borderRadius: BorderRadius.only(
                  bottomLeft:
                      Radius.circular(40),
                  bottomRight:
                      Radius.circular(40),
                ),
              ),

              child: const Column(
                children: [

                  Text(
                    "⛰️",
                    style: TextStyle(
                      fontSize: 60,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Daftar DakiNusa",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Gabung bersama komunitas pendaki Indonesia",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                    textAlign:
                        TextAlign.center,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            Padding(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 25,
              ),

              child: Card(
                elevation: 5,
                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),
                ),

                child: Padding(
                  padding:
                      const EdgeInsets.all(
                    20,
                  ),

                  child: Column(
                    children: [

                      const Text(
                        "Register",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 20,
                      ),

                      TextField(
                        controller:
                            nameController,
                        decoration:
                            const InputDecoration(
                          labelText:
                              "Nama Lengkap",
                          prefixIcon:
                              Icon(
                            Icons.person,
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 15,
                      ),

                      TextField(
                        controller:
                            emailController,
                        decoration:
                            const InputDecoration(
                          labelText:
                              "Email",
                          prefixIcon:
                              Icon(
                            Icons.email,
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 15,
                      ),

                      TextField(
                        controller:
                            passwordController,
                        obscureText:
                            true,
                        decoration:
                            const InputDecoration(
                          labelText:
                              "Password",
                          prefixIcon:
                              Icon(
                            Icons.lock,
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 25,
                      ),

                      SizedBox(
                        width:
                            double.infinity,
                        height: 50,
                        child:
                            ElevatedButton(
                          style:
                              ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color(
                              0xFF2E7D32,
                            ),
                            foregroundColor:
                                Colors.white,
                          ),
                          onPressed:
                              registerUser,
                          child:
                              const Text(
                            "Daftar",
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.pop(
                              context);
                        },
                        child: const Text(
                          "Sudah punya akun? Login",
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}