import 'package:flutter/material.dart';
import 'package:flutter_game/models/game_data.dart';
import 'package:flutter_game/screen/game_detail_page.dart';
import 'package:flutter_game/screen/profile_page.dart';

class HomePage extends StatefulWidget {
  final String username;

  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Welcome, ${widget.username}!',
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        leading: IconButton(
            icon: const Icon(Icons.door_front_door, color: Colors.red),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfilePage(
                    username: widget.username,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(6),
        itemCount: gameList.length,
        itemBuilder: (context, index) {
          final games = gameList[index];
          final isLiked = games.isLiked;

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
            // color: Colors.amber,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
              side: BorderSide(
                color: Colors.black,
                width: 0.5,
              ),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(6),
              leading: SizedBox(
                width: 60,
                height: 90,
                child: Image.network(
                  // games.iamgUrl,
                  '${games.imageUrls[0]}',
                  // $games.imageUrls,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                games.name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 2),
                  Text(
                    games.price,
                    style: const TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 2),
                  // Row(
                  //   children: [
                  //     const Icon(Icons.star, color: Colors.amber, size: 14),
                  //     const SizedBox(width: 3),
                  //     Text(
                  //       '${games.imageUrls} / 10',
                  //       style: const TextStyle(fontSize: 12),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
              isThreeLine: true,
              trailing: IconButton(
                iconSize: 20,
                icon: Icon(
                  isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                  color: isLiked ? Colors.red : null,
                ),
                onPressed: () {
                  setState(() {
                    games.isLiked = !games.isLiked;
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    // const SnackBar(content: Text('${games.name} berhasil disukai!')),
                    const SnackBar(content: Text('berhasil disukai!')),
                  );
                },
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => GameDetailPage(models: games),
                  ),
                ).then((_) {
                  setState(() {});
                });
              },
            ),
          );
        },
      ),
    );
  }
}