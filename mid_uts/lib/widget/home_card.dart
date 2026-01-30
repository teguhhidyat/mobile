import 'package:flutter/material.dart';
import 'package:mid_uts/pages/detail_page.dart';


class HomeCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final String subtitle;

  const HomeCard({
    super.key, 
    required this.title,
    required this.imageUrl,
    required this.subtitle,
  });  

@override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailPage(
              title: title,
               imageUrl: imageUrl,
                subtitle: subtitle
                ),
               ),
             );
            },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          children: [
            Image.asset(
              imageUrl,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            Padding(padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold
                )),
                const SizedBox(height: 6,),
                Text(subtitle,
                  style: TextStyle(color: const Color.fromARGB(255, 72, 72, 72)),)

              ],
            ),)
          ],
        ),
      ),
    );
  }  
}
