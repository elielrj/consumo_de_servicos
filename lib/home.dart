import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  TextEditingController _textEditingController = TextEditingController();
  String _resultado = "Resultado";

  _recuperarCep() async {
    String cep = _textEditingController.text;

    try {
      var url = Uri(
        scheme: "https",
        host: "viacep.com.br",
        path: "/ws/$cep/json/",
      );

      var response = await http.get(url);

      if (response.statusCode == 200) {
        var jsonResponse =
            convert.jsonDecode(response.body) as Map<String, dynamic>;

        print(jsonResponse.toString());

        String logradouro = jsonResponse["logradouro"];
        String complemento = jsonResponse["complemento"];
        String bairro = jsonResponse["bairro"];
        String localidade = jsonResponse["localidade"];

        setState(() {
          _resultado = "Endereço:\n"
              "$logradouro, $complemento, Bairro: $bairro, $localidade";
        });

        print(_resultado);
      } else {
        print('Request failed with status: ${response.statusCode}.');
      }
    } catch (erro) {
      print("Erro: " + erro.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Consumo de Serviço Web"),
      ),
      body: Container(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                  labelText: "Digite um CEP, ex: 01001000"),
              style: const TextStyle(fontSize: 20),
              controller: _textEditingController,
            ),
            ElevatedButton(
              onPressed: _recuperarCep,
              child: const Text("Clique aqui"),
            ),
            Text(_resultado),
          ],
        ),
      ),
    );
  }
}
