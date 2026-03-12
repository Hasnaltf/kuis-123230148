import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'login_page.dart';
import 'home_page.dart';

class DetailPage extends StatelessWidget {

  final Post dummy;

  const DetailPage({super.key, required this.dummy});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Details"),
        centerTitle: true,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: (){
            Navigator.pop(context);
          },
        ),

      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.center,

          children: [

            /// gambar game
            Image.network(
              dummy.imageUrl,
              width: double.infinity,
              height: 180,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 20),

            /// nama game
            Text(
              dummy.username,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold
              ),
            ),

            const SizedBox(height: 10),

            // komentar
            Text(
              "komentar: ${dummy.comments}",
              style: const TextStyle(
                fontSize: 18,
                color: Color.fromARGB(255, 17, 19, 17),
                fontWeight: FontWeight.bold
              ),
            ),

            const SizedBox(height: 10),
            Text(
              "Review: ${dummy.content}",
              style: const TextStyle(
                fontSize: 18,
                color: Color.fromARGB(255, 43, 40, 40),
                fontWeight: FontWeight.bold
              ),
            ),

            const SizedBox(height: 10),
           
          ],
        ),
      ),
    );
  }
}

