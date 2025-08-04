import 'package:flutter/material.dart';

class TransferPage extends StatefulWidget {
  final String avatarUrl;
  final String actionType;

  const TransferPage(
      {super.key, required this.avatarUrl, required this.actionType});

  @override
  State<TransferPage> createState() => _TransferPageState();
}

class _TransferPageState extends State<TransferPage> {
  String amount = '';

  void _onKeyTap(String value) {
    setState(() {
      if (value == 'X') {
        if (amount.isNotEmpty) amount = amount.substring(0, amount.length - 1);
      } else {
        amount += value;
      }
    });
  }

  Widget _buildKey(String value) {
    return GestureDetector(
      onTap: () => _onKeyTap(value),
      child: Container(
        alignment: Alignment.center,
        margin: EdgeInsets.all(4),
        width: 80,
        height: 60,
        decoration: BoxDecoration(
          color: value == 'SEND' ? Colors.black : Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: value == 'SEND'
            ? Text('SEND',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold))
            : Text(value, style: TextStyle(fontSize: 22)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final keys = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '0', '.', 'X'];

    return Scaffold(
      backgroundColor: Color(0xFFFFF176),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20),
            CircleAvatar(
              backgroundImage: NetworkImage(widget.avatarUrl),
              radius: 40,
            ),
            SizedBox(height: 10),
            Text("Request from", style: TextStyle(fontSize: 16)),
            Text(
              widget.actionType == "send" ? "Dwight Roberts" : "Someone",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: 20),
            Text(
              "\$${amount.isEmpty ? '0.00' : amount}",
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.w600),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.flag),
                  hintText: "Say something...",
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            Wrap(
              alignment: WrapAlignment.center,
              children: [...keys.map(_buildKey), _buildKey('SEND')],
            )
          ],
        ),
      ),
    );
  }
}
