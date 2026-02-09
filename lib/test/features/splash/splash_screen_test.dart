import 'package:flutter/material.dart';

class SplashScreenTest extends StatefulWidget {
  const SplashScreenTest({super.key});

  @override
  State<SplashScreenTest> createState() => _SplashScreenTestState();
}

class _SplashScreenTestState extends State<SplashScreenTest> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image.network(
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS8ozvpPBm9u8Zj6YUh5BgOiE8vxiE62BK1mg&s",
            ),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
