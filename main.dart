import 'package:flutter/material.dart';
void main() => runApp(SolvoDriver());
class SolvoDriver extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: DriverHome());
  }
}
class DriverHome extends StatefulWidget {
  @override
  _DriverHomeState createState() => _DriverHomeState();
}
class _DriverHomeState extends State<DriverHome> {
  bool online = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F5F0),
      appBar: AppBar(backgroundColor: Color(0xFF0B3D2E), title: Text("SOLVO. DRIVER", style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white))),
      body: Padding(padding: EdgeInsets.all(18), child: Column(children: [
        Container(padding: EdgeInsets.all(20), decoration: BoxDecoration(color: Color(0xFF0B3D2E), borderRadius: BorderRadius.circular(24)), child: Column(children: [
          Text(online ? "🟢 YOU ARE ONLINE" : "🔴 YOU ARE OFFLINE", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          SizedBox(height: 12),
          Text("Today: KSh 2,450 • 6 Trips", style: TextStyle(color: Color(0xFFFFC72C), fontWeight: FontWeight.bold)),
          SizedBox(height: 16),
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFFFC72C), minimumSize: Size(double.infinity, 55)), onPressed: () => setState(() => online = !online), child: Text(online ? "GO OFFLINE" : "GO ONLINE • START EARNING", style: TextStyle(color: Color(0xFF0B3D2E), fontWeight: FontWeight.w900))),
        ])),
        SizedBox(height: 16),
        Card(child: ListTile(leading: Icon(Icons.person), title: Text("New Request: Westlands → CBD"), subtitle: Text("Joyce • KSh 450 • GOLD"), trailing: ElevatedButton(onPressed: () {}, child: Text("ACCEPT")))),
        Card(child: ListTile(leading: Icon(Icons.account_balance_wallet), title: Text("M-Pesa Payout"), subtitle: Text("Withdraw to M-Pesa"))),
        Card(child: ListTile(leading: Icon(Icons.support_agent), title: Text("Chat Support • ACTIVE"), subtitle: Text("24/7 Prestige Support"))),
      ])),
    );
  }
}
