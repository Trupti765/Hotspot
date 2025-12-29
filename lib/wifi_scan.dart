import 'package:flutter/material.dart';
import 'widgets/app_navbars.dart';
import 'after_scan.dart';

class WifiScanScreen extends StatelessWidget {
  const WifiScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7E6F3),
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(),
            const SizedBox(height: 32),
            Expanded(
              child: Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AfterScanScreen(),
                      ),
                    );
                  },
                  child: Container(
                    width: 260,
                    height: 260,
                    decoration: const BoxDecoration(
                      color: Color(0xFFD3D3D3), // light grey
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        'Tap',
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavBar(selectedIndex: 0),
    );
  }
}
