import 'package:flutter/material.dart';
import 'package:chess_app/src/theme/theme.dart';

class FriendsList extends StatelessWidget {
  const FriendsList({super.key});

  static const _friends = [
    {'name': 'Maya', 'online': true},
    {'name': 'Leo', 'online': true},
    {'name': 'Sofia', 'online': true},
    {'name': 'Jasper', 'online': true},
    {'name': 'Nina', 'online': true},
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 72,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _friends.length,
        itemBuilder: (context, index) {
          final name = _friends[index]['name'] as String;
          final online = _friends[index]['online'] as bool;
          return Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Column(
              children: [
                Stack(
                  children: [
                    const CircleAvatar(
                        radius: 22,
                        backgroundColor: AppTheme.lightBlue,
                        child: Icon(Icons.person,
                            color: AppTheme.primaryBlue, size: 22)),
                    if (online)
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                              color: Colors.greenAccent,
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: AppTheme.bgBottom, width: 2)),
                        ),
                      )
                  ],
                ),
                const SizedBox(height: 4),
                Text(name,
                    style: const TextStyle(
                        color: AppTheme.textDark, fontSize: 10)),
              ],
            ),
          );
        },
      ),
    );
  }
}
