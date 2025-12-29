import 'package:flutter/material.dart';

class AppTopBar extends StatelessWidget {
  final VoidCallback? onWifiTap; // Add callback for Wi-Fi icon

  const AppTopBar({super.key, this.onWifiTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            GestureDetector(
              onTap: onWifiTap, // Use the callback here
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF8A2BE2), Color(0xFFEC4899)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Icon(Icons.wifi, color: Colors.white, size: 36),
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'v2052',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                shadows: [
                  Shadow(
                    color: Colors.black26,
                    offset: Offset(2, 2),
                    blurRadius: 2,
                  ),
                ],
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                  colors: [Color(0xFF8A2BE2), Color(0xFFEC4899)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
              child: Row(
                children: [
                  const Text(
                    '100',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Image.asset('assets/coin.png', width: 20, height: 20),
                  Image.asset('assets/coin.png', width: 16, height: 16),
                ],
              ),
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/requestingmsg');
              },
              child: Image.asset('assets/msg.png', width: 28, height: 28),
            ),
          ],
        ),
      ),
    );
  }
}

class AppBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int)? onTap;
  const AppBottomNavBar({super.key, this.selectedIndex = 0, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, -2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavBarItem(
            icon: Icons.home,
            label: 'Home',
            selected: selectedIndex == 1,
            onTap: () {
              if (selectedIndex != 1) {
                Navigator.pushReplacementNamed(context, '/home');
              }
            },
          ),
          _NavBarItem(
            icon: Icons.wifi,
            label: 'Histroy',
            selected: selectedIndex == 2,
            onTap: () {
              if (selectedIndex != 2) {
                Navigator.pushReplacementNamed(context, '/histroy');
              }
            },
          ),
          _NavBarItem(
            icon: Icons.public_off,
            label: 'Offline',
            selected: selectedIndex == 3,
            onTap: () {
              if (selectedIndex != 3) {
                Navigator.pushReplacementNamed(context, '/offline');
              } else {
                // Ensure the Offline page is refreshed
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/offline',
                  (route) => false,
                );
              }
            },
          ),
          _NavBarItem(
            icon: Icons.account_balance_wallet,
            label: 'Wallet',
            selected: selectedIndex == 4,
            onTap: () {
              if (selectedIndex != 4) {
                Navigator.pushReplacementNamed(context, '/wallet');
              }
            },
          ),
          _NavBarItem(
            icon: Icons.notifications_none,
            label: 'Alert',
            selected: selectedIndex == 5,
            onTap: () {
              if (selectedIndex != 5) {
                Navigator.pushReplacementNamed(context, '/alert');
              }
            },
          ),
        ],
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback? onTap;
  const _NavBarItem({
    required this.icon,
    required this.label,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 32,
            color: selected ? Colors.deepPurple : Colors.black,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: selected ? Colors.deepPurple : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
