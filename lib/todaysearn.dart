import 'package:flutter/material.dart';
import 'widgets/app_navbars.dart';

class TodaysEarnPage extends StatelessWidget {
  const TodaysEarnPage({super.key});

  @override
  Widget build(BuildContext context) {
    final coins = [
      {'name': 'TRS', 'time': '8:30 am', 'amount': '3 coins'},
      {'name': 'Sara', 'time': '9:00 pm', 'amount': '1 coin'},
      {'name': 'One Plus', 'time': '6:15 am', 'amount': '5 coins'},
      {'name': 'VI830', 'time': '7:30 pm', 'amount': '2 coins'},
      {'name': 'V2052', 'time': '10:00 am', 'amount': '4 coins'},
      {'name': 'NBS', 'time': '8:10 am', 'amount': '6 coins'},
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
                const Text(
                  'Todays Coin',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 32,
                    color: Color(0xFF3B3486),
                  ),
                ),
                const SizedBox(width: 8),
                Image.asset('assets/coin.png', width: 28, height: 28),
              ],
            ),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black12),
              ),
              child: Table(
                columnWidths: const {
                  0: FlexColumnWidth(2),
                  1: FlexColumnWidth(2),
                  2: FlexColumnWidth(2),
                },
                children: coins.map((c) => TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                      child: Text(c['name']!, style: const TextStyle(fontSize: 18)),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                      child: Text(c['time']!, style: const TextStyle(fontSize: 18, color: Colors.black54)),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                      child: Row(
                        children: [
                          Text(c['amount']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                          const SizedBox(width: 4),
                          Image.asset('assets/coin.png', width: 18, height: 18),
                        ],
                      ),
                    ),
                  ],
                )).toList(),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavBar(selectedIndex: 2),
    );
  }
}
