// Exemplo de uso do WordService
// Este arquivo demonstra diferentes formas de usar o serviço de geração de Word

import 'services/word_service.dart';

class ExemploUsoWord {
  /// Exemplo 1: Gerar documento simples
  static Future<void> exemploDocumentoSimples() async {
    final caminho = await WordService.gerarDocumentoWord(
      titulo: 'Meu Documento',
      conteudo: 'Este é um exemplo de conteúdo simples.',
      nomeArquivo: 'documento_simples.docx',
    );

    if (caminho != null) {
      await WordService.abrirDocumento(caminho);
    }
  }

  /// Exemplo 2: Gerar documento completo com múltiplos parágrafos
  static Future<void> exemploDocumentoCompleto() async {
    final caminho = await WordService.gerarDocumentoCompleto(
      titulo: 'Relatório Completo',
      paragrafos: [
        'Este é o primeiro parágrafo do documento.',
        'Este é o segundo parágrafo com mais informações.',
        'E aqui está o terceiro parágrafo.',
      ],
      nomeArquivo: 'relatorio_completo.docx',
    );

    if (caminho != null) {
      await WordService.abrirDocumento(caminho);
    }
  }

  /// Exemplo 3: Gerar relatório de vendas
  static Future<void> exemploRelatorioVendas({
    required String nomeCliente,
    required double valorTotal,
    required List<Map<String, dynamic>> itens,
  }) async {
    final paragrafos = [
      'Relatório de Vendas',
      '',
      'Cliente: $nomeCliente',
      'Valor Total: R\$ ${valorTotal.toStringAsFixed(2)}',
      '',
      'Itens:',
    ];

    for (var item in itens) {
      paragrafos.add(
        '• ${item['nome']} - R\$ ${item['valor'].toStringAsFixed(2)}',
      );
    }

    final caminho = await WordService.gerarDocumentoCompleto(
      titulo: 'Relatório de Vendas',
      paragrafos: paragrafos,
      nomeArquivo: 'relatorio_vendas_${DateTime.now().millisecondsSinceEpoch}.docx',
    );

    if (caminho != null) {
      await WordService.abrirDocumento(caminho);
    }
  }
}
