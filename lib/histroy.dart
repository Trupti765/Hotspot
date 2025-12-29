import 'package:flutter/material.dart';
import '../widgets/app_navbars.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  Widget _activityCard(String title, List<Widget> activities) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
          ),
          const SizedBox(height: 16),
          ...activities,
        ],
      ),
    );
  }

  Widget _activityItem({
    required Color color,
    required String title,
    required String subtitle,
    Color? textColor,
    FontWeight? fontWeight,
    Color? bgColor,
    Color? borderColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor ?? Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: borderColor != null ? Border.all(color: borderColor) : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 14,
            height: 14,
            margin: const EdgeInsets.only(top: 4, right: 8),
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: textColor ?? Colors.black,
                    fontWeight: fontWeight ?? FontWeight.normal,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 14, color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8E8F9),
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(95), // Increase height by 15px
        child: Padding(
          padding: EdgeInsets.only(top: 35), // Increase top padding to 35px
          child: AppTopBar(),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            children: [
              _activityCard('Recent data Activity', [
                _activityItem(
                  color: Colors.green,
                  title: 'shared 250 MB with Jake',
                  subtitle: '5 minutes ago   +8 coins',
                  textColor: Colors.green[900],
                  fontWeight: FontWeight.bold,
                  bgColor: Colors.green[50]!,
                  borderColor: Colors.green[100],
                ),
                _activityItem(
                  color: Colors.blue,
                  title: 'Received 500 MB with from Maria',
                  subtitle: '12 minutes ago   -3 coins',
                  fontWeight: FontWeight.bold,
                  bgColor: Colors.blue[50]!,
                  borderColor: Colors.blue[100],
                ),
                _activityItem(
                  color: const Color.fromARGB(255, 205, 45, 45),
                  title: 'Data alert sent to 12 users',
                  subtitle: '18 minutes ago',
                  textColor: const Color.fromARGB(255, 171, 62, 62),
                  fontWeight: FontWeight.bold,
                  bgColor: Colors.red[50]!,
                  borderColor: Colors.red[100],
                ),
              ]),
              _activityCard('Yesterday data Activity', [
                _activityItem(
                  color: Colors.green,
                  title: 'shared 250 MB with Jake',
                  subtitle: '5 minutes ago   +8 coins',
                  textColor: Colors.green[900],
                  fontWeight: FontWeight.bold,
                  bgColor: Colors.green[50]!,
                  borderColor: Colors.green[100],
                ),
                _activityItem(
                  color: Colors.blue,
                  title: 'Received 500 MB with from Maria',
                  subtitle: '12 minutes ago   -3 coins',
                  textColor: Colors.blue[900],
                  fontWeight: FontWeight.bold,
                  bgColor: Colors.blue[50]!,
                  borderColor: Colors.blue[100],
                ),
                _activityItem(
                  color: const Color.fromARGB(255, 205, 45, 45),
                  title: 'Data alert sent to 12 users',
                  subtitle: '18 minutes ago ',
                  textColor: const Color.fromARGB(255, 171, 62, 62),
                  fontWeight: FontWeight.bold,
                  bgColor: Colors.red[50]!,
                  borderColor: Colors.red[100],
                ),
              ]),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNavBar(selectedIndex: 2),
    );
  }
}
