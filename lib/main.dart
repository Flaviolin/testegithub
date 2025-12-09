// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, sized_box_for_whitespace
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'services/word_service.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meu App',
      home: PrincipalView(),
    );
  }
}

class PrincipalView extends StatefulWidget {
  const PrincipalView({super.key});

  @override
  State<PrincipalView> createState() => _PrincipalViewState();
}

class _PrincipalViewState extends State<PrincipalView> {
  //
  // Atributos
  //

  //Identificador do formulário
  var formKey = GlobalKey<FormState>();

  //Controladores dos campos de texto
  var txtValor1 = TextEditingController();
  var txtValor2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.fromLTRB(50, 100, 50, 100),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              //

              //imagem

              Image.asset(
                'lib/imagens/imagen.jpg',
                width: 200,
                height: 200,
              ),
              // CAMPO DE TEXTO
              //
              TextFormField(
                controller: txtValor1,
                style: TextStyle(fontSize: 32),
                decoration: InputDecoration(
                  labelText: 'Valor 1',
                  border: OutlineInputBorder(),
                ),
                //
                // Validação
                //
                validator: (value) {
                  if (value == null) {
                    return 'Informe um valor';
                  } else if (value.isEmpty) {
                    return 'Informe um valor';
                  } else if (double.tryParse(value) == null) {
                    return 'Informe um valor NUMÉRICO';
                  }
                  //Retornar null significa que o campo
                  //foi validado com sucesso!
                  return null;
                },
              ),

              SizedBox(height: 30),

              TextFormField(
                controller: txtValor2,
                style: TextStyle(fontSize: 32),
                decoration: InputDecoration(
                  labelText: 'Valor 2',
                  border: OutlineInputBorder(),
                ),
                //
                // Validação
                //
                validator: (value) {
                  if (value == null) {
                    return 'Informe um valor';
                  } else if (value.isEmpty) {
                    return 'Informe um valor';
                  } else if (double.tryParse(value) == null) {
                    return 'Informe um valor NUMÉRICO';
                  }

                  //Retornar null significa que o campo
                  //foi validado com sucesso!
                  return null;
                },
              ),

              SizedBox(height: 30),

              //
              // BOTÃO GERAR DOCUMENTO WORD
              //
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade100,
                  foregroundColor: Colors.green.shade900,
                  minimumSize: Size(double.infinity, 50),
                ),
                onPressed: () async {
                  // Gerar documento Word com os resultados das operações
                  if (formKey.currentState!.validate()) {
                    double v1 = double.parse(txtValor1.text);
                    double v2 = double.parse(txtValor2.text);
                    double soma = v1 + v2;
                    double multiplicacao = v1 * v2;
                    double divisao = v1 / v2;

                    // Mostrar loading
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => Center(
                        child: CircularProgressIndicator(),
                      ),
                    );

                    // Gerar documento Word
                    final caminhoArquivo = await WordService.gerarDocumentoCompleto(
                      titulo: 'Relatório de Cálculos',
                      paragrafos: [
                        'Este documento contém os resultados das operações matemáticas realizadas.',
                        '',
                        'Valor 1: $v1',
                        'Valor 2: $v2',
                        '',
                        'Resultados:',
                        '• Soma: $v1 + $v2 = $soma',
                        '• Multiplicação: $v1 × $v2 = $multiplicacao',
                        '• Divisão: $v1 ÷ $v2 = $divisao',
                      ],
                      nomeArquivo: 'relatorio_calculos.docx',
                    );

                    // Fechar loading
                    Navigator.of(context).pop();

                    if (caminhoArquivo != null) {
                      // Abrir o documento gerado
                      await WordService.abrirDocumento(caminhoArquivo);
                      
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Documento Word gerado com sucesso!'),
                          backgroundColor: Colors.green,
                          duration: Duration(seconds: 3),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Erro ao gerar documento Word'),
                          backgroundColor: Colors.red,
                          duration: Duration(seconds: 3),
                        ),
                      );
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Por favor, preencha os campos corretamente'),
                        backgroundColor: Colors.orange,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }
                },
                icon: Icon(Icons.description),
                label: Text(
                  'Gerar Documento Word',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),

              SizedBox(height: 30),

              //
              // BOTÃO
              //
              //ElevatedButton, OutlinedButton, TextButton
              Row(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade100,
                      foregroundColor: Colors.blue.shade900,
                      minimumSize: Size(10, 10),
                    ),
                    onPressed: () {
                      //
                      // Chamar os VALIDADORES
                      //
                      if (formKey.currentState!.validate()) {
                        //Os campos foram validados com sucesso!
                  
                        // recuperar as informações dos campos de texto
                  
                        setState(() {
                          //retornar o conteudo do campo valor 1
                          double v1 = double.parse(txtValor1.text);
                          //retornar o ocnteudo do campo valor 2
                          double v2 = double.parse(txtValor2.text);
                          double resultado = v1 + v2;
                  
                          //exibir o resultado
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Resultado: $resultado'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        });
                      }
                    },
                    child: Text(
                      'Soma',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade100,
                      foregroundColor: Colors.blue.shade900,
                      minimumSize: Size(20, 10),
                    ),
                    onPressed: () {
                      //
                      // Chamar os VALIDADORES
                      //
                      if (formKey.currentState!.validate()) {
                        //Os campos foram validados com sucesso!
                  
                        // recuperar as informações dos campos de texto
                  
                        setState(() {
                          //retornar o conteudo do campo valor 1
                          double v1 = double.parse(txtValor1.text);
                          //retornar o ocnteudo do campo valor 2
                          double v2 = double.parse(txtValor2.text);
                          double resultado = v1 * v2;
                  
                          //exibir o resultado
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Resultado: $resultado'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        });
                      }
                    },
                    child: Text(
                      'Multiplicação',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade100,
                      foregroundColor: Colors.blue.shade900,
                      minimumSize: Size(20, 10),
                    ),
                    onPressed: () {
                      //
                      // Chamar os VALIDADORES
                      //
                      if (formKey.currentState!.validate()) {
                        //Os campos foram validados com sucesso!
                  
                        // recuperar as informações dos campos de texto
                  
                        setState(() {
                          //retornar o conteudo do campo valor 1
                          double v1 = double.parse(txtValor1.text);
                          //retornar o ocnteudo do campo valor 2
                          double v2 = double.parse(txtValor2.text);
                          double resultado = v1 / v2;
                  
                          //exibir o resultado
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Resultado: $resultado'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        });
                      }
                    },
                    child: Text(
                      'Divisão',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
