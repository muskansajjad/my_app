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
    Future.delayed(const Duration(seconds: 30), () {
      Get.offAllNamed('/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF3E8FF),
              Color(0xFFEDE7F6),
              Color(0xFF7B2CBF),
              Color(0xFF2A0A5E),
            ],
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 30),

            // LOGO ICON - Calendar + Star
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 60,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFF4A148C),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.calendar_today,
                              size: 40, color: Colors.white),
                        ],
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      color: Color(0xFF7B2CBF),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.star,
                        color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // EVENT HUB TITLE
            RichText(
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: 'Event ',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF2A0A5E),
                    ),
                  ),
                  TextSpan(
                    text: 'Hub',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF7B2CBF),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 5),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                    width: 50,
                    child: Divider(
                        color: Colors.purple, thickness: 2)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text('Make Every Moment Special',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2A0A5E))),
                ),
                SizedBox(
                    width: 30,
                    child: Divider(
                        color: Colors.purple, thickness: 2)),
              ],
            ),

            const SizedBox(height: 30),
            const Text('Plan • Book • Celebrate',
                style: TextStyle(
                    fontSize: 28,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2A0A5E))),

            const Spacer(),

            // BOTTOM IMAGE - Celebration
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(25),
                topRight: Radius.circular(25),
              ),
              child: Image.network(
                'https://images.unsplash.com/photo-1530103862676-de8c9debad1d?w=800',
                height: 280,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),
            const CircularProgressIndicator(color: Colors.white),
            const SizedBox(height: 10),
            const Text('Loading...',
                style: TextStyle(color: Colors.white, fontSize: 16)),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}