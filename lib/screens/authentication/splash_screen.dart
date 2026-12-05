import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // 3 second baad login par jayega
    Future.delayed(const Duration(seconds: 3), () {
      Get.offAllNamed('/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0FF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Upar wali Balloons wali image
              SizedBox(
                height: 280,
                width: double.infinity,
                child: Image.asset(
                  'assets/balloons.png',
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 20),

              // Beech wala Circle + Balloons Icon
              Container(
                height: 150,
                width: 150,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.withOpacity(0.2),
                      blurRadius: 15,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.celebration,
                  size: 80,
                  color: Colors.purple,
                ),
              ),

              const SizedBox(height: 20),

              // EVENT HUB Text
              const Text(
                'EVENT HUB',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4A148C),
                  letterSpacing: 2,
                ),
              ),

              const SizedBox(height: 10),

              // Tagline
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                  'Unforgettable Moments,\nBeautifully Planned',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Neeche wali Balloons wali image
              SizedBox(
                height: 200,
                width: double.infinity,
                child: Image.asset(
                  'assets/balloons.png',
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}