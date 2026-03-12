import 'package:flutter/material.dart';
import 'package:flutter_game/models/game_data.dart';

class GameDetailPage extends StatelessWidget {
  
  final GameStore models;
  const GameDetailPage({super.key, required this.models});
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'models Details',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.network(
              '${models.imageUrls[0]}',
              height: 300,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    models.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Release Date ${models.releaseDate}',
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    models.about,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 16),

                  // Row(
                  //   children: [
                  //     const Text('Genre: ', style: TextStyle(fontWeight: FontWeight.bold)),
                  //     Expanded(child: Text(models.name)),
                  //   ],
                  // ),
                  // const SizedBox(height: 4),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Tags: ', style: TextStyle(fontWeight: FontWeight.bold)),
                      Expanded(child: Text(models.tags.join(', '))),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.center,
                  //   children: [
                  //     const Icon(Icons.star, color: Colors.orange, size: 28),
                  //     const SizedBox(width: 8),
                  //     Text(
                  //       'Rated ${models.name}/10',
                  //       style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  //     ),
                  //   ],
                  // ),
                  // const SizedBox(height: 24),

                  // Text(
                  //   'Release Date ${models.reviewAverage}',
                  //   style: const TextStyle(fontSize: 14, color: Colors.grey),
                  // ),
                  // const SizedBox(height: 16),

                  // Text(
                  //   'Release Date ${models.reviewCount}',
                  //   style: const TextStyle(fontSize: 14, color: Colors.grey),
                  // ),
                  // const SizedBox(height: 16),

                  // Text(
                  //   models.reviewAverage,
                  //   textAlign: TextAlign.justify,
                  //   style: const TextStyle(fontSize: 14),
                  // ),
                  // const SizedBox(height: 16),

                  // Text(
                  //   models.reviewCount,
                  //   textAlign: TextAlign.justify,
                  //   style: const TextStyle(fontSize: 14),
                  // ),
                  // const SizedBox(height: 16),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Review Average: ', style: TextStyle(fontWeight: FontWeight.bold)),
                      Expanded(child: Text(models.reviewAverage)),
                    ],
                  ),
                  const SizedBox(height: 24),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Revies Count: ', style: TextStyle(fontWeight: FontWeight.bold)),
                      Expanded(child: Text(models.reviewCount)),
                    ],
                  ),
                  const SizedBox(height: 24),


                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: (){
                        Navigator.pop(context);

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Berhasil Download!')),
                              );


                       },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                        backgroundColor: Colors.purple.shade50,
                      ),
                      child: const Text('Download'),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}