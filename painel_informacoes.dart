import 'package:flutter/material.dart';

class PainelInformacoes extends StatelessWidget {
  const PainelInformacoes({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Informações Extras",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),

            SizedBox(height: 15),

            Text("Umidade: 65%"),
            SizedBox(height: 10),

            Text("Vento: 12 km/h"),
            SizedBox(height: 10),

            Text("Sensação térmica: 30°C"),
            SizedBox(height: 10),

            Text("Nascer do sol: 06:10"),
          ],
        ),
      ),
    );
  }
}