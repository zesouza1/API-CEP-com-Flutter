import 'package:flutter/material.dart';
import 'API.dart';
import 'modal.dart';
import 'loading.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ConsultaCepPage(),
    );
  }
}

class ConsultaCepPage extends StatefulWidget {
  const ConsultaCepPage({super.key});

  @override
  State<ConsultaCepPage> createState() => _ConsultaCepPageState();
}

class _ConsultaCepPageState extends State<ConsultaCepPage> {
  final TextEditingController _cepController = TextEditingController();
  String rua = '';
  String bairro = '';
  String cidade = '';

  @override
  void dispose() {
    _cepController.dispose();
    super.dispose();
  }

  void buscarCEP() async {
    String cep = _cepController.text.trim();

    if (cep.isEmpty) {
      showModalErro(context, 'Digite um CEP');
      return;
    }

    try {
      Loading.show(context, mensagem: 'Consultando CEP...');
      final dadosCEP = await consultaCEP(int.parse(cep), context);
      setState(() {
        rua = dadosCEP?['street'] ?? '';
        bairro = dadosCEP?['neighborhood'] ?? '';
        cidade = dadosCEP?['city'] ?? '';
      });
    } catch (e) {
      Loading.hide();
      if (e.toString().contains('Failed host lookup')) {
        showModalErro(context, 'Sem conexão com a internet');
      } else {
        showModalErro(context, e.toString());
      }
    } finally {
      Loading.hide();
      _cepController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Consulta CEP'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _cepController,
              maxLength: 8,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Digite um CEP',
              ),
            ),
            TextButton(
              onPressed: buscarCEP,
              child: const Text('Consultar'),
            ),
            Text('Rua:  $rua'),
            Text('Bairro :  $bairro'),
            Text('Cidade:  $cidade'),
          ],
        ),
      ),
    );
  }
}