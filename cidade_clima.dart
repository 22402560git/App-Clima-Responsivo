import 'package:flutter/material.dart';

class CidadeClima {
  final String nome;
  final String temperatura;
  final String condicao;
  final IconData icone;

  CidadeClima({
    required this.nome,
    required this.temperatura,
    required this.condicao,
    required this.icone,
  });
}