import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';
import 'cidade_card.dart';

class AreaCidades extends StatelessWidget {
  final List<CidadeClima> cidades;
  final int colunas;
  final bool celular;

  const AreaCidades({
    super.key,
    required this.cidades,
    required this.colunas,
    required this.celular,
  });

  @override
  Widget build(BuildContext context) {
    final lista = celular ? cidades.take(4).toList() : cidades;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: lista.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: colunas,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.85,
      ),
      itemBuilder: (context, index) {
        return CidadeCard(cidade: lista[index]);
      },
    );
  }
}