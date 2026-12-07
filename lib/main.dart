
import 'package:flutter/material.dart';

void main() {
  runApp(const HoodTransferApp());
}

class HoodTransferApp extends StatelessWidget {
  const HoodTransferApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HOOD TRANSFER',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF101010),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE3B957),
          surface: Color(0xFF202020),
        ),
      ),
      home: const WalletHome(),
    );
  }
}

class WalletHome extends StatefulWidget {
  const WalletHome({super.key});

  @override
  State<WalletHome> createState() => _WalletHomeState();
}

class _WalletHomeState extends State<WalletHome> {
  int selectedTab = 0;
  bool showBalance = true;

  final Color gold = const Color(0xFFE3B957);

  void notify(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF101010),
        title: Text(
          'HOOD TRANSFER',
          style: TextStyle(
            color: gold,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => notify('Notifications coming soon'),
            icon: Icon(Icons.notifications_none, color: gold),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome back!',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              'Your money. Your control.',
              style: TextStyle(color: gold.withOpacity(0.8)),
            ),
            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(23),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF473719), Color(0xFF17130D)],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFB58A35)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'TOTAL WALLET BALANCE',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          showBalance ? 'GH₵ 12,850.00' : 'GH₵ ••••••',
                          style: TextStyle(
                            color: gold,
                            fontSize: 27,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() => showBalance = !showBalance);
                        },
                        icon: Icon(
                          showBalance
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: gold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'DEMO BALANCE',
                    style: TextStyle(color: Colors.white54, fontSize: 11),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),
            const Text(
              'Wallet services',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 13,
              mainAxisSpacing: 13,
              childAspectRatio: 1.35,
              children: [
                service(Icons.send, 'Send money'),
                service(Icons.call_received, 'Receive money'),
                service(Icons.add_circle_outline, 'Add money'),
                service(Icons.account_balance, 'Withdraw'),
              ],
            ),

            const SizedBox(height: 28),
            const Text(
              'My currencies',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),

            currencyTile('GHS', 'Ghana cedi', '12,850.00'),
            currencyTile('USD', 'US dollar', '250.00'),
            currencyTile('GBP', 'British pound', '100.00'),
            currencyTile('EUR', 'Euro', '75.00'),

            const SizedBox(height: 25),
            Center(
              child: Text(
                'HOOD TRANSFER © 2026',
                style: TextStyle(color: gold.withOpacity(0.6)),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedTab,
        backgroundColor: const Color(0xFF202020),
        selectedItemColor: gold,
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() => selectedTab = index);
          notify(['Home', 'Wallet', 'Transfers', 'History', 'Profile'][index]);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.wallet), label: 'Wallet'),
          BottomNavigationBarItem(icon: Icon(Icons.swap_horiz), label: 'Transfer'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget service(IconData icon, String name) {
    return InkWell(
      onTap: () => notify('$name feature coming soon'),
      borderRadius: BorderRadius.circular(15),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF222222),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: const Color(0xFF66502A)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: gold, size: 30),
            const SizedBox(height: 9),
            Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  Widget currencyTile(String code, String name, String amount) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF222222),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFF473719),
            child: Text(code, style: TextStyle(color: gold)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(name, style: const TextStyle(fontSize: 15)),
          ),
          Text(amount, style: TextStyle(color: gold)),
        ],
      ),
    );
  }
}
￼Enter
