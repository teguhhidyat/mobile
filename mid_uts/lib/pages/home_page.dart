import 'package:flutter/material.dart';
import 'package:mid_uts/widget/home_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Jenis Bunga"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: const [ 
              HomeCard(title: "Bunga Tulip", imageUrl: "assets/image1.jpg", subtitle: "Bunga tulip berasal dari wilayah Eropa dan Asia Tengah. Tulip dikenal dengan bentuk kelopaknya yang sederhana namun elegan serta warna yang beragam seperti merah, kuning, dan ungu."),
              HomeCard(title: "Bunga Lily", imageUrl: "assets/image2.jpg", subtitle: "Bunga lily memiliki kelopak besar dan harum yang khas. Bunga ini melambangkan kesucian, keanggunan, dan ketulusan. Lily sering digunakan sebagai tanaman hias maupun bunga potong dalam berbagai acara."),
              HomeCard(title: "Bunga Matahari", imageUrl: "assets/image3.jpg", subtitle: "Bunga matahari dikenal dengan bentuknya yang besar dan warna kuning cerah. Bunga ini selalu menghadap ke arah matahari dan melambangkan keceriaan, semangat, serta harapan."),
              SizedBox(height: 16,)
            ],
          ),
        ),
        ),
    );
  }
}