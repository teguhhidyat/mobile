import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget{
  final String title;
  final String imageUrl;
  final String subtitle;

  const DetailPage({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              imageUrl,
              width: double.infinity,
              fit: BoxFit.cover,
              ),

            Padding
            (padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 81, 79, 81), 
                  ),
                )
              ],
            ),)
          ],
        ),
      ),
    );
  }
}