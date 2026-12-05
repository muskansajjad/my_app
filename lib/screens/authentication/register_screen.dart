import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool isPassHidden = true;
  bool isConfirmHidden = true;
  bool agree = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF3E8FF), Color(0xFF7B2CBF)],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // اوپر والا حصہ
              Container(
                height: 220,
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(35),
                    bottomRight: Radius.circular(35),
                  ),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.calendar_month,
                        size: 65, color: Color(0xFF4A148C)),
                    SizedBox(height: 5),
                    Text('Event Hub',
                        style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF2A0A5E))),
                    Text('Plan • Book • Celebrate',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF7B2CBF))),
                    SizedBox(height: 10),
                    Text('Create Account ✨',
                        style: TextStyle(
                            fontSize: 22,
                            fontStyle: FontStyle.italic,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2A0A5E))),
                  ],
                ),
              ),

              // سفید کارڈ
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  children: [
                    const Text('Join Us Today!',
                        style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    const Text('Create your account to start celebrating 💜',
                        style: TextStyle(color: Colors.grey)),
                    const SizedBox(height: 20),

                    // Full Name
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Full Name',
                        prefixIcon: const Icon(Icons.person,
                            color: Color(0xFF7B2CBF)),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20)),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Email
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Email Address',
                        prefixIcon: const Icon(Icons.email,
                            color: Color(0xFF7B2CBF)),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20)),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Password
                    TextField(
                      obscureText: isPassHidden,
                      decoration: InputDecoration(
                        hintText: 'Password',
                        prefixIcon: const Icon(Icons.lock,
                            color: Color(0xFF7B2CBF)),
                        suffixIcon: IconButton(
                          icon: Icon(isPassHidden
                              ? Icons.visibility_off
                              : Icons.visibility),
                          onPressed: () {
                            setState(() {
                              isPassHidden = !isPassHidden;
                            });
                          },
                        ),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20)),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Confirm Password
                    TextField(
                      obscureText: isConfirmHidden,
                      decoration: InputDecoration(
                        hintText: 'Confirm Password',
                        prefixIcon: const Icon(Icons.lock_outline,
                            color: Color(0xFF7B2CBF)),
                        suffixIcon: IconButton(
                          icon: Icon(isConfirmHidden
                              ? Icons.visibility_off
                              : Icons.visibility),
                          onPressed: () {
                            setState(() {
                              isConfirmHidden = !isConfirmHidden;
                            });
                          },
                        ),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20)),
                      ),
                    ),
                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Checkbox(
                            value: agree,
                            activeColor: Colors.purple,
                            onChanged: (v) {
                              setState(() => agree = v!);
                            }),
                        const Expanded(
                            child: Text(
                                'I agree to Terms & Privacy Policy')),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Sign Up Button
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {
                          Get.toNamed('/login');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7B2CBF),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20)),
                        ),
                        child: const Text('→ Sign Up',
                            style: TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(height: 15),
                    const Row(children: [
                      Expanded(child: Divider()),
                      Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Text('OR')),
                      Expanded(child: Divider()),
                    ]),
                    const SizedBox(height: 15),
                    Row(children: [
                      Expanded(
                          child: OutlinedButton(
                              onPressed: () {},
                              child: const Text('G  Google',
                                  style:
                                      TextStyle(color: Colors.black)))),
                      const SizedBox(width: 10),
                      Expanded(
                          child: OutlinedButton(
                              onPressed: () {},
                              child: const Text('  Apple',
                                  style:
                                      TextStyle(color: Colors.black)))),
                    ]),
                    const SizedBox(height: 15),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('Already have an account? '),
                          GestureDetector(
                            onTap: () => Get.toNamed('/login'),
                            child: const Text('Login →',
                                style: TextStyle(
                                    color: Colors.purple,
                                    fontWeight: FontWeight.bold)),
                          ),
                        ]),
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