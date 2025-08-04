import 'package:collectapp/transfer.dart';
import 'package:flutter/material.dart';
import 'dart:math';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  final List<String> avatars = [
    'https://i.pravatar.cc/150?img=1',
    'https://i.pravatar.cc/150?img=2',
    'https://i.pravatar.cc/150?img=3',
    'https://i.pravatar.cc/150?img=4',
    'https://i.pravatar.cc/150?img=5',
  ];

  late AnimationController _orbitController;

  @override
  void initState() {
    _orbitController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 10),
    )..repeat();
    super.initState();
  }

  @override
  void dispose() {
    _orbitController.dispose();
    super.dispose();
  }

  void _onAvatarDropped(String action, String avatarUrl) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) =>
            TransferPage(avatarUrl: avatarUrl, actionType: action),
        transitionsBuilder: (_, animation, __, child) {
          return ScaleTransition(scale: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF176),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 100,
              left: 0,
              right: 0,
              child: Center(
                child: SizedBox(
                  width: 300,
                  height: 300,
                  child: AnimatedBuilder(
                    animation: _orbitController,
                    builder: (_, __) {
                      return Stack(
                        children: List.generate(avatars.length, (i) {
                          final angle = (2 * pi / avatars.length) * i +
                              _orbitController.value * 2 * pi;
                          final dx = 120 * cos(angle);
                          final dy = 120 * sin(angle);

                          return Positioned(
                            left: 130 + dx,
                            top: 130 + dy,
                            child: Draggable<String>(
                              data: avatars[i],
                              feedback: CircleAvatar(
                                backgroundImage: NetworkImage(avatars[i]),
                                radius: 30,
                              ),
                              childWhenDragging: Opacity(
                                opacity: 0.5,
                                child: CircleAvatar(
                                  backgroundImage: NetworkImage(avatars[i]),
                                  radius: 30,
                                ),
                              ),
                              child: CircleAvatar(
                                backgroundImage: NetworkImage(avatars[i]),
                                radius: 30,
                              ),
                            ),
                          );
                        }),
                      );
                    },
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 220,
              left: 20,
              child: DragTarget<String>(
                onAccept: (data) => _onAvatarDropped("send", data),
                builder: (context, candidates, rejects) => Container(
                  width: 150,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.send, size: 32),
                      Text("Payment"),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 220,
              right: 20,
              child: DragTarget<String>(
                onAccept: (data) => _onAvatarDropped("collect", data),
                builder: (context, candidates, rejects) => Container(
                  width: 150,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.account_balance_wallet, size: 32),
                      Text("Collect Money"),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
