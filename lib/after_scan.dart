import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import '../widgets/app_navbars.dart';
import 'liveconnected_page.dart';

// Initialize the logger
final logger = Logger();

class AfterScanScreen extends StatelessWidget {
  const AfterScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7E6F3),
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(),
            const SizedBox(height: 16),
            // Large wifi icon in a green circle
            Center(
              child: Container(
                width: 220,
                height: 220,
                decoration: const BoxDecoration(
                  color: Color(0xFFA8F5C2),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(Icons.wifi, size: 100, color: Color(0xFF2CB67D)),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Available Nearby
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.grey.shade300, width: 2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 12.0,
                        horizontal: 16.0,
                      ),
                      child: Text(
                        'Available Nearby',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.grey[800],
                        ),
                      ),
                    ),
                    const Divider(height: 1, thickness: 1),
                    SizedBox(
                      height: 150, // Increased height for better visibility
                      child: SingleChildScrollView(
                        child: Column(
                          children: const [
                            _NearbyRow(name: 'TSR'),
                            _NearbyRow(name: 'Sara'),
                            _NearbyRow(name: 'One Plus'),
                          ],
                        ),
                      ),
                    ),
                  ],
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

class _NearbyRow extends StatefulWidget {
  final String name;
  const _NearbyRow({required this.name});

  @override
  State<_NearbyRow> createState() => _NearbyRowState();
}

class _NearbyRowState extends State<_NearbyRow> {
  bool _requested = false;

  void _showAcceptDialog() async {
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Accept Request?'),
        content: Text('Do you want to accept the request from ${widget.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Accept'),
          ),
        ],
      ),
    );
    if (accepted == true) {
      _showOtpDialog();
    }
  }

  void _showOtpDialog() {
    final otp = List.generate(
      8,
      (_) =>
          (0 + (9 * (DateTime.now().microsecond % 10) / 9).round()).toString(),
    ).join();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Temporary Password'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Temporary Password: $otp',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Enter Password',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
              onChanged: (value) {
                // Store the entered password
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // Simulate connecting the device
              logger.d('Connecting to the device with the entered password...');
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LiveConnectedPage(),
                ),
              );
            },
            child: const Text('Connect'),
          ),
        ],
      ),
    );
  }

  void _sendRequest() {
    // Logic to send the request to another device
    // This is a placeholder for the actual implementation
    logger.d('Request sent to ${widget.name}');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              widget.name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              '20mb',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black54,
                fontSize: 14,
              ),
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: _requested
                ? null
                : () {
                    setState(() => _requested = true);
                    _showAcceptDialog();
                    _sendRequest();
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF1976D2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
              minimumSize: const Size(0, 32),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              _requested ? 'Requested' : 'Request',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Invitation sent successfully!'),
                  backgroundColor: Colors.green,
                  duration: Duration(seconds: 2),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF1976D2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
              minimumSize: const Size(0, 32),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text(
              'Invite',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
