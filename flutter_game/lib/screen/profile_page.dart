import 'package:flutter/material.dart';
import 'package:flutter_game/screen/home_page.dart';

class ProfilePage extends StatelessWidget {
  final String username;

  const ProfilePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Profile",
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Foto profil
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                "https://i.pravatar.cc/300",
              ),
            ),

            const SizedBox(height: 20),

            // Username
            Text(
              username,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Valentino Abinata",
              style: TextStyle(
                fontSize: 14,
                color: Colors.black,
              ),
            ),

            const Text(
              "123230013",
              style: TextStyle(
                fontSize: 14,
                color: Colors.black,
              ),
            ),

            const Text(
              "Hobiku adalah merupakan bilek ketika pov, di ketika kan namun ketika mengetika",
              style: TextStyle(
                fontSize: 14,
                color: Colors.black,
                
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 30),

            // Tombol kembali ke movie list
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        HomePage(username: username),
                  ),
                );
              },
              child: const Text(
                "Back to Games List",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}