import 'package:flutter/material.dart';
import 'catalogue.dart';

class Acceuil extends StatelessWidget {
  const Acceuil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('')),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/images/used-phone-seller-logo-old-phone-seller-icon-vector.png',
                height: 500,
              ),
              const SizedBox(height: 60),
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Catalogue(title: 'Catalogue'),
                      ),
                    );
                  },
                  child: const Text('Voir le catalogue'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
