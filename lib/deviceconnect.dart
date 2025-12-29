import 'package:flutter/material.dart';
import 'widgets/app_navbars.dart';

class DeviceConnectPage extends StatelessWidget {
  const DeviceConnectPage({super.key});

  @override
  Widget build(BuildContext context) {
    final devices = [
      'TRS',
      'Sara',
      'One Plus',
    ];
    return Scaffold(
      backgroundColor: const Color(0xFFE8E8F9),
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(95), // Increase height by 15px
        child: Padding(
          padding: EdgeInsets.only(top: 35), // Add 35px top padding
          child: AppTopBar(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.groups, size: 32, color: Colors.black54),
                const SizedBox(width: 8),
                const Text(
                  'Device Connect',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 28,
                    color: Color(0xFF3B3486),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            ...devices.map((name) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.black12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF8B8B8B),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                      ),
                      onPressed: () {},
                      child: const Text('Connect', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                      ),
                      onPressed: () {},
                      child: const Text('Disconnect', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            )),
          ],
        ),
      ),
      bottomNavigationBar:  AppBottomNavBar(selectedIndex: 2),
    );
  }
}
