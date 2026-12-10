import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // Yahan apna eSewa aur USDT ka text daalna
  final String esewaDetails = "eSewa: 9816410965 (Bas Mati Badhai)";
  final String usdtAddress = "0xa26b762bb5cd75089900c338cbc747871c8801d7";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_currentIndex == 0 ? "Dukaan Saathi" : "Settings"),
      ),
      body: _currentIndex == 0 ? _buildHome() : _buildSettings(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: const Color(0xFF1B5E20),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton(
              backgroundColor: const Color(0xFFFF6D00),
              onPressed: () {},
              child: const Icon(Icons.add, color: Colors.white),
            )
          : null,
    );
  }

  Widget _buildHome() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Namaste, Sharma Kirana Store!", 
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildCard("Collection", "₹ 12,450", const Color(0xFFE8F5E9)),
              _buildCard("Pending", "₹ 4,320", const Color(0xFFFFEBEE)),
            ],
          ),
          const SizedBox(height: 24),
          const Text("Quick Actions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          _buildActionTile(Icons.person_add, "Add Customer", Colors.blue),
          _buildActionTile(Icons.message, "Send Reminder", Colors.orange),
          _buildActionTile(Icons.bar_chart, "View Reports", Colors.purple),
        ],
      ),
    );
  }

  Widget _buildCard(String title, String amount, Color color) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.45,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 14)),
          const SizedBox(height: 8),
          Text(amount, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildActionTile(IconData icon, String title, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color.withOpacity(0.2), child: Icon(icon, color: color)),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }

  Widget _buildSettings() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text("Upgrade to Pro", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text("Get unlimited customers and auto-reminders."),
        const SizedBox(height: 16),
        Card(
          color: const Color(0xFFFFF3E0),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const Text("Scan to Pay via eSewa", style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                QrImageView(data: esewaDetails, size: 150),
                Text(esewaDetails, textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          color: const Color(0xFFE3F2FD),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const Text("Scan to Pay via USDT (BEP20)", style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                QrImageView(data: usdtAddress, size: 150),
                Text(usdtAddress, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF6D00),
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          onPressed: () {
            // Yahan Payment Done ka logic aayega
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Payment request sent to Admin!")),
            );
          },
          child: const Text("Payment Done", style: TextStyle(color: Colors.white, fontSize: 16)),
        ),
      ],
    );
  }
}
