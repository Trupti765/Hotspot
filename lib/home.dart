import 'package:flutter/material.dart';
import 'widgets/app_navbars.dart';
import 'wifi_scan.dart';

class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  bool _hotspotOn = false;
  bool isBroadcasting = false; // Add this state variable
  bool isRequesting = false; // Add this state variable

  int getSelectedIndex(String routeName) {
    switch (routeName) {
      case '/home':
        return 0;
      case '/histroy':
        return 1;
      case '/offline':
        return 2;
      case '/wallet':
        return 3;
      case '/alert':
        return 4;
      default:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Removed unused variable 'currentRoute'
    return Scaffold(
      backgroundColor: const Color(0xFFE7E6F3),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                'Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Profile'),
              onTap: () {
                Navigator.pushNamed(context, '/profile');
              },
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Logout'),
              onTap: () {
                Navigator.pushNamed(context, '/logout');
              },
            ),
            ListTile(
              leading: Icon(Icons.wifi),
              title: Text('Hotspot Creation'),
              onTap: () {
                Navigator.pushNamed(context, '/hotspotcreation');
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
              onTap: () {
                Navigator.pushNamed(context, '/settings');
              },
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar
            AppTopBar(
              onWifiTap: () {
                Scaffold.of(context).openDrawer();
              },
            ),
            const SizedBox(height: 30),
            // Request/Broadcast Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          isRequesting =
                              !isRequesting; // Toggle requesting state
                        });
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const WifiScanScreen(),
                          ),
                        );
                      },
                      child: Card(
                        color: isRequesting
                            ? Colors.blue
                            : Colors.white, // Change color based on state
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 18.0),
                          child: Center(
                            child: Text(
                              'Request\nData',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: isRequesting
                                    ? Colors.white
                                    : Colors.black,
                                
                                
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          isBroadcasting =
                              !isBroadcasting; // Toggle broadcasting state
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              isBroadcasting
                                  ? 'Broadcasting data with nearby users...'
                                  : 'You are stopped broadcasting.',
                            ),
                            backgroundColor: isBroadcasting
                                ? Colors.green
                                : Colors.blue,
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      child: Card(
                        color: isBroadcasting
                            ? Colors.blue
                            : Colors.white, // Change color based on state
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 18.0),
                          child: Center(
                            child: Text(
                              'Broadcasting\nData',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: isBroadcasting
                                    ? Colors.white
                                    : Colors.black, // Adjust text color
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
            // Wifi Hotspot Switch
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 20,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.grey.shade300, width: 2),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: CircleAvatar(
                        backgroundColor: _hotspotOn
                            ? Colors.greenAccent.shade100
                            : Colors.grey.shade200,
                        radius: 32,
                        child: Icon(
                          Icons.wifi,
                          size: 36,
                          color: _hotspotOn ? Colors.green : Colors.grey,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Wifi Hotspot',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                          Text(
                            _hotspotOn ? 'Active and earning' : 'Tap to Start',
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: _hotspotOn,
                      activeThumbColor: Colors.blue,
                      onChanged: (val) {
                        setState(() {
                          _hotspotOn = val;
                        });
                      },
                    ),
                    const SizedBox(width: 12),
                  ],
                ),
              ),
            ),
            // Stats Cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 20.0),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/deviceconnect');
                        },
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              children: const [
                                Row(
                                  children: [
                                    Icon(Icons.group, color: Colors.blue),
                                    SizedBox(width: 6),
                                    Text(
                                      'Connected',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8),
                                Text(
                                  '0',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 22,
                                  ),
                                ),
                                Text(
                                  'Active User',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 20.0),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            children: const [
                              Row(
                                children: [
                                  Icon(Icons.access_time, color: Colors.green),
                                  SizedBox(width: 6),
                                  Text(
                                    'Session',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                              Text(
                                '0m',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22,
                                ),
                              ),
                              Text(
                                'Sharing time',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 10.0),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                    'assets/sharedata.png',
                                    width: 24,
                                    height: 24,
                                  ),
                                  const SizedBox(width: 6),
                                  const Text(
                                    'Data Shared',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                              Text(
                                '0MB',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22,
                                ),
                              ),
                              Text(
                                'this session',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 10.0),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/todaysearn');
                        },
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      'assets/coin.png',
                                      width: 24,
                                      height: 24,
                                    ),
                                    SizedBox(width: 6),
                                    const Text(
                                      'Todays',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  '0',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 22,
                                  ),
                                ),
                                const Text(
                                  'Coin earned',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      // Bottom Navigation Bar
      bottomNavigationBar: AppBottomNavBar(selectedIndex: 1),
    );
  }
}
