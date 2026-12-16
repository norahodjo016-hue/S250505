// ignore: file_names
import 'models/telephones.dart';
import 'package:flutter/material.dart';

class Catalogue extends StatefulWidget {
  const Catalogue({super.key, required this.title});

  final String title;

  @override
  State<Catalogue> createState() => _CatalogueState();
}

class _CatalogueState extends State<Catalogue> {
  List<Telephones> telephones = [
    Telephones(
      nom: 'Samsung Galaxy S21',
      description:
          'Smartphone haut de gamme avec écran AMOLED et caméra avancée.',
      prix: 115000,
      marque: 'Samsung',
      image_url: 'assets/images/samsung_galaxy_s21.jpg',
    ),
    Telephones(
      nom: 'iPhone 13 Pro',
      description:
          'Le dernier iPhone avec un design élégant et des performances exceptionnelles.',
      prix: 130000,
      marque: 'Apple',
      image_url: 'assets/images/iphone_13_pro.jpg',
    ),
    Telephones(
      nom: 'Google Pixel 6',
      description:
          'Smartphone avec un appareil photo de qualité et une expérience Android pure.',
      prix: 120000,
      marque: 'Google',
      image_url: 'assets/images/google_pixel_6.jpg',
    ),
    Telephones(
      nom: 'OnePlus 9 Pro',
      description:
          'Smartphone puissant avec un écran fluide et une charge rapide.',
      prix: 135000,
      marque: 'OnePlus',
      image_url: 'assets/images/oneplus_9_pro.jpg',
    ),
    Telephones(
      description:
          'Smartphone abordable avec des fonctionnalités décentes pour un usage quotidien.',
      nom: 'Xiaomi Redmi Note 10',
      prix: 150000,
      marque: 'Xiaomi',
      image_url: 'assets/images/xiaomi_redmi_note_10.jpg',
    ),
    Telephones(
      nom: 'Sony Xperia 1 III',
      description:
          'Smartphone haut de gamme avec un écran 4K et des fonctionnalités multimédias avancées.',
      prix: 250000,
      marque: 'Sony',
      image_url: 'assets/images/sony_xperia_1_iii.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [
          Card(
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: telephones.length,
        itemBuilder: (context, index) {
          final telephone = telephones[index];

          return Card(
            elevation: 10,
            child: Container(
              height: 95,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    child: telephone.image_url.isNotEmpty
                        ? Image.asset(
                            telephone.image_url,
                            height: 150,
                            width: 50,
                          )
                        : const Icon(Icons.restaurant),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          telephone.nom,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          telephone.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text("${telephone.prix} FCFA"),
                      ],
                    ),
                  ),
                  Row(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
