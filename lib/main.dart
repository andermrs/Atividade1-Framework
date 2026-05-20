import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

void main() {
  runApp(
    DevicePreview(
      builder: (context) => MeuApp(),
    ),
  );
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 102, 0, 255),
          secondary: const Color.fromARGB(255, 69, 72, 170),
        ),
      ),

      // Define qual tela será exibida primeiro.
      home: TeladDesign(),
    );
  }
}

class TeladDesign extends StatefulWidget {
  const TeladDesign({super.key});

  @override
  State<TeladDesign> createState() => _TeladDesignState();
}

class _TeladDesignState extends State<TeladDesign> {
  var perguntaSelecionada = 0;

  final List<Map<String, dynamic>> perguntas = [
    {
      'pergunta': 'Quem é essa pessoa',
      'imagem':
          'https://static.wikia.nocookie.net/famosos/images/8/87/Neymar_Foto_Oficial.jpg/revision/latest?cb=20231103144820&path-prefix=pt-br',
      'respostas': ['Neymar', 'André Machado', 'cara do ttk que imita o neymar'],
    },
    {
      'pergunta': 'Qual fruta é essa?',
      'imagem':
          'https://static.wikia.nocookie.net/roblox-blox-piece/images/4/4b/Dragon_%28East%29_Fruit.png/revision/latest/scale-to-width-down/1200?cb=20241222155214',
      'respostas': ['Maçã', 'pitaya', 'dragon'],
    },
    {
      'pergunta': 'Qual cor aparece aqui?',
      'imagem':
          'https://img.magnific.com/fotos-premium/um-fundo-branco-com-um-fundo-branco-com-uma-cor-branca-com-um-padrao-de-pontos-e-um-branco_1277297-38849.jpg?w=360',
      'respostas': ['transparente', 'branco', 'nenhuma'],
    },
  ];

  void responder() {
    setState(() {
      perguntaSelecionada++;

      if (perguntaSelecionada >= perguntas.length) {
        perguntaSelecionada = 0;
      }
    });

    print('Pergunta Respondida. Nova posição: $perguntaSelecionada');
  }

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;
    final perguntaAtual = perguntas[perguntaSelecionada];
    final List<String> respostas =
        List<String>.from(perguntaAtual['respostas']);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Perguntas',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 10,
          ),
        ),
        backgroundColor: cores.secondary,
        centerTitle: true,
      ),
      body: Column(
        children: [
          TextosPergunta(perguntaAtual['pergunta']),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Image.network(
              perguntaAtual['imagem'],
              height: 150,
              width: 150,
              fit: BoxFit.cover,
            ),
          ),
          BotaoResposta(respostas[0], responder),
          BotaoResposta(respostas[1], responder),
          BotaoResposta(respostas[2], responder),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}

class BotaoResposta extends StatelessWidget {
  final String texto;
  final VoidCallback aoClicar;
  const BotaoResposta(this.texto, this.aoClicar, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 5,
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onPressed: () {
          print('Resposta escolhida: $texto');

          aoClicar();
        },
        child: Text(texto),
      ),
    );
  }
}

class TextosPergunta extends StatelessWidget {
  final String texto;

  const TextosPergunta(this.texto, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(20),
      child: Text(
        texto,
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
