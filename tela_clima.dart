import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';
import '../widgets/area_cidades.dart';
import '../widgets/painel_informacoes.dart';

class TelaClima extends StatelessWidget {
  const TelaClima({super.key});

  @override
  Widget build(BuildContext context) {
    final largura = MediaQuery.of(context).size.width;

    bool celular = largura < 600;
    bool tablet = largura >= 600 && largura < 900;
    bool desktop = largura >= 900;

    int colunas = 1;

    if (tablet) {
      colunas = 2;
    } else if (desktop) {
      colunas = 3;
    }

    final cidades = [
      CidadeClima(
        nome: "Belo Horizonte",
        temperatura: "28°C",
        condicao: "Ensolarado",
        icone: Icons.wb_sunny,
      ),
      CidadeClima(
        nome: "Curitiba",
        temperatura: "17°C",
        condicao: "Chuvoso",
        icone: Icons.water_drop,
      ),
      CidadeClima(
        nome: "São Paulo",
        temperatura: "22°C",
        condicao: "Nublado",
        icone: Icons.cloud,
      ),
      CidadeClima(
        nome: "Rio de Janeiro",
        temperatura: "31°C",
        condicao: "Quente",
        icone: Icons.wb_sunny,
      ),
      CidadeClima(
        nome: "Porto Alegre",
        temperatura: "19°C",
        condicao: "Vento Forte",
        icone: Icons.air,
      ),
      CidadeClima(
        nome: "Salvador",
        temperatura: "30°C",
        condicao: "Ensolarado",
        icone: Icons.sunny,
      ),
      CidadeClima(
        nome: "Recife",
        temperatura: "29°C",
        condicao: "Tempestade",
        icone: Icons.thunderstorm,
      ),
      CidadeClima(
        nome: "Fortaleza",
        temperatura: "32°C",
        condicao: "Quente",
        icone: Icons.wb_sunny,
      ),
      CidadeClima(
        nome: "Brasília",
        temperatura: "26°C",
        condicao: "Nublado",
        icone: Icons.cloud,
      ),
      CidadeClima(
        nome: "Manaus",
        temperatura: "33°C",
        condicao: "Chuvoso",
        icone: Icons.water_drop,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Clima Agora"),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                AspectRatio(
                  aspectRatio: 4 / 1,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.lightBlue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: FittedBox(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "☀️ Clima Agora",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Confira as condições do tempo em diversas cidades.",
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: const [
                    Chip(label: Text("Ensolarado")),
                    Chip(label: Text("Chuvoso")),
                    Chip(label: Text("Frio")),
                    Chip(label: Text("Quente")),
                    Chip(label: Text("Nublado")),
                    Chip(label: Text("Vento Forte")),
                    Chip(label: Text("Tempestade")),
                  ],
                ),

                const SizedBox(height: 20),

                Text(
                  "Largura atual: ${largura.toStringAsFixed(0)} px",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),

                Text(
                  "Dispositivo: ${celular ? "Celular" : tablet ? "Tablet" : "Desktop"}",
                ),

                if (tablet)
                  Padding(
                    padding: const EdgeInsets.only(top: 15),
                    child: ElevatedButton(
                      onPressed: () {},
                      child: const Text("Ver previsão para 7 dias"),
                    ),
                  ),

                if (desktop)
                  const Padding(
                    padding: EdgeInsets.only(top: 15),
                    child: Text(
                      "🌎 Dados climáticos atualizados em tempo real.",
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                const SizedBox(height: 20),

                desktop
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 3,
                            child: AreaCidades(
                              cidades: cidades,
                              colunas: colunas,
                              celular: celular,
                            ),
                          ),
                          const SizedBox(width: 20),
                          const Expanded(
                            child: PainelInformacoes(),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          AreaCidades(
                            cidades: cidades,
                            colunas: colunas,
                            celular: celular,
                          ),
                          const SizedBox(height: 20),
                          const PainelInformacoes(),
                        ],
                      ),
              ],
            ),
          );
        },
      ),
    );
  }
}