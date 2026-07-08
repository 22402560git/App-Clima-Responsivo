import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';

class CidadeCard extends StatelessWidget {
  final CidadeClima cidade;

  const CidadeCard({
    super.key,
    required this.cidade,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              cidade.icone,
              color: Colors.orange,
              size: 45,
            ),
            const SizedBox(height: 10),

            Text(
              cidade.nome,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 8),

            Text(
              cidade.temperatura,
              style: const TextStyle(
                fontSize: 22,
                color: Colors.red,
              ),
            ),

            const SizedBox(height: 8),

            Text(cidade.condicao),

            const Spacer(),

            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "${cidade.nome}: ${cidade.temperatura} - ${cidade.condicao}",
                    ),
                  ),
                );
              },
              child: const Text("Ver detalhes"),
            ),
          ],
        ),
      ),
    );
  }
}