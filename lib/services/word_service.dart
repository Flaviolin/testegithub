import 'dart:io';
import 'package:docx/docx.dart' as docx;
import 'package:path_provider/path_provider.dart';
import 'package:open_filex/open_filex.dart';

class WordService {
  /// Gera um documento Word com conteúdo personalizado
  static Future<String?> gerarDocumentoWord({
    required String titulo,
    required String conteudo,
    String? nomeArquivo,
  }) async {
    try {
      // Criar um novo documento Word
      final docxFile = docx.Docx.create();

      // Adicionar título
      docxFile.addParagraph(
        docx.Paragraph.create()
          ..addText(titulo, bold: true, size: 24)
          ..alignment = docx.ParagraphAlignment.center,
      );

      // Adicionar espaço
      docxFile.addParagraph(docx.Paragraph.create());

      // Adicionar conteúdo
      docxFile.addParagraph(
        docx.Paragraph.create()
          ..addText(conteudo, size: 12)
          ..alignment = docx.ParagraphAlignment.left,
      );

      // Obter diretório para salvar o arquivo
      final directory = await getApplicationDocumentsDirectory();
      final nomeArquivoFinal = nomeArquivo ?? 'documento_${DateTime.now().millisecondsSinceEpoch}.docx';
      final filePath = '${directory.path}/$nomeArquivoFinal';

      // Salvar o documento
      final file = File(filePath);
      await file.writeAsBytes(await docxFile.save());

      return filePath;
    } catch (e) {
      print('Erro ao gerar documento Word: $e');
      return null;
    }
  }

  /// Gera um documento Word com múltiplos parágrafos e formatação
  static Future<String?> gerarDocumentoCompleto({
    required String titulo,
    required List<String> paragrafos,
    String? nomeArquivo,
  }) async {
    try {
      final docxFile = docx.Docx.create();

      // Título principal
      docxFile.addParagraph(
        docx.Paragraph.create()
          ..addText(titulo, bold: true, size: 28)
          ..alignment = docx.ParagraphAlignment.center,
      );

      docxFile.addParagraph(docx.Paragraph.create());

      // Adicionar cada parágrafo
      for (var paragrafo in paragrafos) {
        if (paragrafo.isNotEmpty) {
          docxFile.addParagraph(
            docx.Paragraph.create()
              ..addText(paragrafo, size: 12)
              ..alignment = docx.ParagraphAlignment.justify,
          );
        }
        docxFile.addParagraph(docx.Paragraph.create());
      }

      // Adicionar data no final
      docxFile.addParagraph(
        docx.Paragraph.create()
          ..addText('Gerado em: ${DateTime.now().toString().split('.')[0]}', 
                    italic: true, size: 10)
          ..alignment = docx.ParagraphAlignment.right,
      );

      final directory = await getApplicationDocumentsDirectory();
      final nomeArquivoFinal = nomeArquivo ?? 'documento_${DateTime.now().millisecondsSinceEpoch}.docx';
      final filePath = '${directory.path}/$nomeArquivoFinal';

      final file = File(filePath);
      await file.writeAsBytes(await docxFile.save());

      return filePath;
    } catch (e) {
      print('Erro ao gerar documento Word completo: $e');
      return null;
    }
  }

  /// Abre o documento Word gerado
  static Future<void> abrirDocumento(String caminhoArquivo) async {
    try {
      await OpenFilex.open(caminhoArquivo);
    } catch (e) {
      print('Erro ao abrir documento: $e');
    }
  }
}
