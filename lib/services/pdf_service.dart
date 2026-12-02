import 'dart:typed_data';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../l10n/l10n.dart';
import '../models/paciente.dart';
import '../models/registro_glicemia.dart';
import '../widgets/fonte_faixas.dart';
import 'unidade_service.dart';

class PdfService {
  // ── Cores ─────────────────────────────────────────────────────────────────
  static final _azulEscuro   = PdfColor.fromHex('#1E3A8A');
  static final _azul         = PdfColor.fromHex('#2563EB');
  static final _cinzaFundo   = PdfColor.fromHex('#F8FAFC');
  static final _cinzaBorda   = PdfColor.fromHex('#E2E8F0');
  static final _cinza        = PdfColor.fromHex('#64748B');
  static final _texto        = PdfColor.fromHex('#0F172A');
  static final _azulClaro    = PdfColor.fromHex('#93C5FD');

  static final _verde        = PdfColor.fromHex('#059669');
  static final _verdeClaro   = PdfColor.fromHex('#ECFDF5');
  static final _verdeBorda   = PdfColor.fromHex('#A7F3D0');

  static final _laranja      = PdfColor.fromHex('#D97706');
  static final _laranjaClaro = PdfColor.fromHex('#FFFBEB');
  static final _laranjaBorda = PdfColor.fromHex('#FDE68A');

  static final _vermelho     = PdfColor.fromHex('#DC2626');
  static final _vermelhoClaro = PdfColor.fromHex('#FEF2F2');
  static final _vermelhoBorda = PdfColor.fromHex('#FECACA');

  // Getters: o formato segue o idioma atual (Intl.defaultLocale).
  static DateFormat get _fmtData => DateFormat.yMd();
  static DateFormat get _fmtHora => DateFormat.Hm();
  static DateFormat get _fmtTs   => DateFormat.yMd().add_Hm();
  static AppLocalizations get _t => L10n.atual;
  static String get _u => UnidadeService.sufixo;

  // ── API pública ───────────────────────────────────────────────────────────

  static Future<Uint8List> gerarRelatorio({
    required List<RegistroGlicemia> registros,
    Paciente? paciente,
    required DateTime inicio,
    required DateTime fim,
  }) async {
    final doc = pw.Document(
      title: _t.pdfTitulo,
      author: _t.appTitle,
    );

    final bold    = pw.Font.helveticaBold();
    final regular = pw.Font.helvetica();
    final periodo = '${_fmtData.format(inicio)} - ${_fmtData.format(fim)}';
    final gerado  = _fmtTs.format(DateTime.now());

    // Página 1 — Resumo
    doc.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4,
      margin: pw.EdgeInsets.zero,
      build: (_) => _paginaResumo(registros, paciente, periodo, gerado, bold, regular),
    ));

    // Páginas 2+ — Histórico
    if (registros.isNotEmpty) {
      doc.addPage(pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.fromLTRB(28, 16, 28, 24),
        header: (ctx) => _headerHistorico(periodo, ctx.pageNumber, bold, regular),
        footer: (ctx) => _rodape(ctx.pageNumber, regular),
        build: (_)   => [_tabelaHistorico(registros, bold, regular)],
      ));
    }

    return doc.save();
  }

  // ── Página de resumo ──────────────────────────────────────────────────────

  static pw.Widget _paginaResumo(
    List<RegistroGlicemia> registros,
    Paciente? paciente,
    String periodo,
    String gerado,
    pw.Font bold,
    pw.Font regular,
  ) {
    final stats = registros.isEmpty ? null : _calcularStats(registros);
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.stretch,
      children: [
        _headerPrincipal(periodo, gerado, bold, regular),
        pw.Expanded(
          child: pw.Padding(
            padding: const pw.EdgeInsets.fromLTRB(28, 20, 28, 0),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.stretch,
              children: [
                if (paciente != null) ...[
                  _cardPaciente(paciente, bold, regular),
                  pw.SizedBox(height: 16),
                ],
                if (stats == null)
                  pw.Center(
                    child: pw.Text(_t.pdfNenhumaMedicao,
                      style: pw.TextStyle(font: regular, fontSize: 12, color: _cinza)),
                  )
                else ...[
                  _tituloSecao(_t.resumoGeral, bold),
                  pw.SizedBox(height: 10),
                  _secaoResumo(stats, bold, regular),
                  pw.SizedBox(height: 18),
                  _tituloSecao(_t.distribuicaoNivel, bold),
                  pw.SizedBox(height: 10),
                  _secaoDistribuicao(stats, bold, regular),
                  pw.SizedBox(height: 18),
                  _tituloSecao(_t.mediaPorRefeicao, bold),
                  pw.SizedBox(height: 10),
                  _secaoRefeicoes(stats, bold, regular),
                ],
              ],
            ),
          ),
        ),
        _rodape(1, regular),
      ],
    );
  }

  // ── Cabeçalho principal ───────────────────────────────────────────────────

  static pw.Widget _headerPrincipal(
      String periodo, String gerado, pw.Font bold, pw.Font regular) {
    return pw.Container(
      color: _azulEscuro,
      padding: const pw.EdgeInsets.fromLTRB(28, 22, 28, 22),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        children: [
          pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Text(_t.appTitle,
              style: pw.TextStyle(font: bold, fontSize: 20, color: PdfColors.white)),
            pw.SizedBox(height: 3),
            pw.Text(_t.pdfTitulo,
              style: pw.TextStyle(font: regular, fontSize: 11, color: _azulClaro)),
          ]),
          pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.end, children: [
            pw.Text(_t.pdfPeriodo(periodo),
              style: pw.TextStyle(font: bold, fontSize: 10, color: PdfColors.white)),
            pw.SizedBox(height: 3),
            pw.Text(_t.pdfGeradoEm(gerado),
              style: pw.TextStyle(font: regular, fontSize: 9, color: _azulClaro)),
          ]),
        ],
      ),
    );
  }

  // ── Cabeçalho do histórico ────────────────────────────────────────────────

  static pw.Widget _headerHistorico(
      String periodo, int pagina, pw.Font bold, pw.Font regular) {
    return pw.Container(
      padding: const pw.EdgeInsets.only(bottom: 10),
      decoration: pw.BoxDecoration(
        border: pw.Border(bottom: pw.BorderSide(color: _cinzaBorda, width: 0.5)),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Row(children: [
            pw.Container(
              width: 4, height: 14,
              decoration: pw.BoxDecoration(
                color: _azul,
                borderRadius: const pw.BorderRadius.all(pw.Radius.circular(2)),
              ),
            ),
            pw.SizedBox(width: 8),
            pw.Text(_t.pdfHistorico,
              style: pw.TextStyle(font: bold, fontSize: 13, color: _texto)),
          ]),
          pw.Text(_t.pdfPeriodo(periodo),
            style: pw.TextStyle(font: regular, fontSize: 9, color: _cinza)),
        ],
      ),
    );
  }

  // ── Rodapé ────────────────────────────────────────────────────────────────

  static pw.Widget _rodape(int pagina, pw.Font regular) {
    return pw.Container(
      padding: const pw.EdgeInsets.fromLTRB(28, 8, 28, 12),
      decoration: pw.BoxDecoration(
        border: pw.Border(top: pw.BorderSide(color: _cinzaBorda, width: 0.5)),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text('${_t.appTitle} - ${_t.pdfTitulo}',
            style: pw.TextStyle(font: regular, fontSize: 8, color: _cinza)),
          pw.Text(_t.pdfPagina(pagina),
            style: pw.TextStyle(font: regular, fontSize: 8, color: _cinza)),
        ],
      ),
    );
  }

  // ── Card do paciente ──────────────────────────────────────────────────────

  static pw.Widget _cardPaciente(Paciente p, pw.Font bold, pw.Font regular) {
    final partes = [
      p.nome,
      if (p.idade != null) _t.pdfIdade(_t.idadeAnos(p.idade!)),
      if (p.peso != null) _t.pdfPeso(NumberFormat('0.0').format(p.peso)),
    ];
    return pw.Container(
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        color: PdfColor.fromHex('#EFF6FF'),
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(6)),
        border: pw.Border.all(color: PdfColor.fromHex('#BFDBFE'), width: 0.5),
      ),
      child: pw.Row(children: [
        pw.Text('${_t.pdfPaciente}  ',
          style: pw.TextStyle(font: regular, fontSize: 10, color: _cinza)),
        pw.Text(partes.join('  ·  '),
          style: pw.TextStyle(font: bold, fontSize: 10, color: _texto)),
      ]),
    );
  }

  // ── Título de seção ───────────────────────────────────────────────────────

  static pw.Widget _tituloSecao(String texto, pw.Font bold) {
    return pw.Row(children: [
      pw.Container(
        width: 4, height: 14,
        decoration: pw.BoxDecoration(
          color: _azul,
          borderRadius: const pw.BorderRadius.all(pw.Radius.circular(2)),
        ),
      ),
      pw.SizedBox(width: 8),
      pw.Text(texto,
        style: pw.TextStyle(font: bold, fontSize: 13, color: _texto)),
    ]);
  }

  // ── Resumo geral ──────────────────────────────────────────────────────────

  static pw.Widget _secaoResumo(_Stats s, pw.Font bold, pw.Font regular) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.stretch,
      children: [
        pw.Row(children: [
          pw.Expanded(child: _statBox(_t.media, s.media.round(), bold, regular)),
          pw.SizedBox(width: 10),
          pw.Expanded(child: _statBox(_t.menor, s.menor, bold, regular)),
          pw.SizedBox(width: 10),
          pw.Expanded(child: _statBox(_t.maior, s.maior, bold, regular)),
        ]),
        pw.SizedBox(height: 8),
        pw.Text(_t.pdfTotalMedicoes(s.total),
          style: pw.TextStyle(font: regular, fontSize: 10, color: _cinza)),
      ],
    );
  }

  static pw.Widget _statBox(String label, int valor, pw.Font bold, pw.Font regular) {
    final nivel = _nivelDe(valor);
    final (cor, corClara, corBorda) = _coresNivel(nivel);
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      decoration: pw.BoxDecoration(
        color: corClara,
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(6)),
        border: pw.Border.all(color: corBorda, width: 0.5),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        children: [
          pw.Text(label,
            style: pw.TextStyle(font: regular, fontSize: 9, color: _cinza)),
          pw.SizedBox(height: 5),
          pw.Text(UnidadeService.numero(valor),
            style: pw.TextStyle(font: bold, fontSize: 24, color: cor)),
          pw.Text(_u,
            style: pw.TextStyle(font: regular, fontSize: 8, color: _cinza)),
          pw.SizedBox(height: 5),
          pw.Container(
            padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: pw.BoxDecoration(
              color: cor,
              borderRadius: const pw.BorderRadius.all(pw.Radius.circular(10)),
            ),
            child: pw.Text(_labelNivel(nivel),
              style: pw.TextStyle(font: bold, fontSize: 8, color: PdfColors.white)),
          ),
        ],
      ),
    );
  }

  // ── Distribuição ──────────────────────────────────────────────────────────

  static pw.Widget _secaoDistribuicao(_Stats s, pw.Font bold, pw.Font regular) {
    return pw.Column(children: [
      _barraNivel('${_t.nivelNormal}  (${_t.faixaNormal(UnidadeService.limiteAlto)} $_u)', s.normal,    s.total, _verde,   _verdeClaro,   bold, regular),
      pw.SizedBox(height: 8),
      _barraNivel('${_t.nivelAlto}  (${_t.faixaAlto(UnidadeService.limiteAlto, UnidadeService.fimAlto).replaceAll('–', '-')} $_u)', s.alto,      s.total, _laranja, _laranjaClaro, bold, regular),
      pw.SizedBox(height: 8),
      _barraNivel('${_t.nivelMuitoAlto}  (${_t.pdfFaixaMuitoAlto('${UnidadeService.limiteMuitoAlto} $_u')})', s.muitoAlto, s.total, _vermelho, _vermelhoClaro, bold, regular),
      pw.SizedBox(height: 8),
      pw.Align(
        alignment: pw.Alignment.centerLeft,
        child: pw.Text('${_t.fonte}: ${_t.fonteFaixasTitulo.replaceAll('—', '-')}, ${_t.tabela1} - $fonteFaixasUrl. ${_t.fonteFaixasAviso}',
          style: pw.TextStyle(font: regular, fontSize: 7, color: _cinza)),
      ),
    ]);
  }

  static pw.Widget _barraNivel(
    String label, int count, int total,
    PdfColor cor, PdfColor corClara,
    pw.Font bold, pw.Font regular,
  ) {
    final pct       = total > 0 ? count / total : 0.0;
    final filled    = (pct * 100).round().clamp(0, 100);
    final empty     = 100 - filled;
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.stretch,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(label,
              style: pw.TextStyle(font: regular, fontSize: 10, color: _texto)),
            pw.Text('$count  ·  ${(pct * 100).round()}%',
              style: pw.TextStyle(font: bold, fontSize: 10, color: cor)),
          ],
        ),
        pw.SizedBox(height: 5),
        pw.Row(children: [
          if (filled > 0)
            pw.Expanded(flex: filled, child: pw.Container(height: 8, color: cor)),
          if (empty > 0)
            pw.Expanded(flex: empty,  child: pw.Container(height: 8, color: corClara)),
        ]),
      ],
    );
  }

  // ── Média por refeição ────────────────────────────────────────────────────

  static pw.Widget _secaoRefeicoes(_Stats s, pw.Font bold, pw.Font regular) {
    if (s.mediaPorRefeicao.isEmpty) return pw.SizedBox();
    final entradas = s.mediaPorRefeicao.entries.toList()
      ..sort((a, b) => a.value.compareTo(b.value));

    return pw.Table(
      border: pw.TableBorder.all(color: _cinzaBorda, width: 0.5),
      columnWidths: const {
        0: pw.FlexColumnWidth(3),
        1: pw.FlexColumnWidth(2),
        2: pw.FlexColumnWidth(1.5),
      },
      children: [
        pw.TableRow(
          decoration: pw.BoxDecoration(color: _azulEscuro),
          children: [
            _celulaHeader(_t.refeicao, bold),
            _celulaHeader(_t.media, bold),
            _celulaHeader(_t.pdfNivel, bold),
          ],
        ),
        for (int i = 0; i < entradas.length; i++)
          pw.TableRow(
            decoration: pw.BoxDecoration(
              color: i.isEven ? _cinzaFundo : PdfColors.white,
            ),
            children: [
              _celulaTexto(entradas[i].key, regular),
              _celulaTexto(UnidadeService.comUnidade(entradas[i].value), bold),
              _celulaNivel(_nivelDe(entradas[i].value.round()), bold),
            ],
          ),
      ],
    );
  }

  // ── Tabela de histórico ───────────────────────────────────────────────────

  static pw.Widget _tabelaHistorico(
      List<RegistroGlicemia> registros, pw.Font bold, pw.Font regular) {
    return pw.Table(
      border: pw.TableBorder.all(color: _cinzaBorda, width: 0.5),
      columnWidths: const {
        0: pw.FixedColumnWidth(68),
        1: pw.FixedColumnWidth(44),
        2: pw.FlexColumnWidth(3),
        3: pw.FixedColumnWidth(72),
        4: pw.FixedColumnWidth(66),
      },
      children: [
        pw.TableRow(
          decoration: pw.BoxDecoration(color: _azulEscuro),
          children: [
            _celulaHeader(_t.pdfData,  bold),
            _celulaHeader(_t.pdfHora,  bold),
            _celulaHeader(_t.refeicao, bold),
            _celulaHeader(_t.pdfValor, bold),
            _celulaHeader(_t.pdfNivel, bold),
          ],
        ),
        for (int i = 0; i < registros.length; i++)
          pw.TableRow(
            decoration: pw.BoxDecoration(
              color: i.isEven ? _cinzaFundo : PdfColors.white,
            ),
            children: [
              _celulaTexto(_fmtData.format(registros[i].dataHora), regular),
              _celulaTexto(_fmtHora.format(registros[i].dataHora), regular),
              _celulaTexto(registros[i].refeicao, regular),
              _celulaValor(registros[i].valor, registros[i].nivel, bold),
              _celulaNivel(registros[i].nivel, bold),
            ],
          ),
      ],
    );
  }

  // ── Células ───────────────────────────────────────────────────────────────

  static pw.Widget _celulaHeader(String texto, pw.Font bold) => pw.Padding(
    padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
    child: pw.Text(texto,
      style: pw.TextStyle(font: bold, fontSize: 9, color: PdfColors.white)),
  );

  static pw.Widget _celulaTexto(String texto, pw.Font font) => pw.Padding(
    padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 5),
    child: pw.Text(texto,
      style: pw.TextStyle(font: font, fontSize: 9, color: _texto)),
  );

  static pw.Widget _celulaValor(int valor, NivelGlicemia nivel, pw.Font bold) {
    final (cor, _, _) = _coresNivel(nivel);
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      child: pw.Text(UnidadeService.comUnidade(valor),
        style: pw.TextStyle(font: bold, fontSize: 9, color: cor)),
    );
  }

  static pw.Widget _celulaNivel(NivelGlicemia nivel, pw.Font bold) {
    final (cor, corClara, _) = _coresNivel(nivel);
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: pw.Container(
        padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: pw.BoxDecoration(
          color: corClara,
          borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
        ),
        child: pw.Text(_labelNivel(nivel),
          style: pw.TextStyle(font: bold, fontSize: 8, color: cor)),
      ),
    );
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  static NivelGlicemia _nivelDe(int v) {
    if (v < 140) return NivelGlicemia.normal;
    if (v < 200) return NivelGlicemia.alto;
    return NivelGlicemia.muitoAlto;
  }

  static String _labelNivel(NivelGlicemia n) => switch (n) {
    NivelGlicemia.normal    => _t.nivelNormal,
    NivelGlicemia.alto      => _t.nivelAlto,
    NivelGlicemia.muitoAlto => _t.nivelMuitoAlto,
  };

  static (PdfColor, PdfColor, PdfColor) _coresNivel(NivelGlicemia n) => switch (n) {
    NivelGlicemia.normal    => (_verde,   _verdeClaro,   _verdeBorda),
    NivelGlicemia.alto      => (_laranja, _laranjaClaro, _laranjaBorda),
    NivelGlicemia.muitoAlto => (_vermelho, _vermelhoClaro, _vermelhoBorda),
  };

  static _Stats _calcularStats(List<RegistroGlicemia> lista) {
    int norm = 0, alt = 0, mAlto = 0;
    int minV = lista.first.valor, maxV = lista.first.valor, soma = 0;
    final somaRef = <String, int>{};
    final contRef = <String, int>{};

    for (final r in lista) {
      soma += r.valor;
      if (r.valor < minV) minV = r.valor;
      if (r.valor > maxV) maxV = r.valor;
      switch (r.nivel) {
        case NivelGlicemia.normal:    norm++;  break;
        case NivelGlicemia.alto:      alt++;   break;
        case NivelGlicemia.muitoAlto: mAlto++; break;
      }
      somaRef[r.refeicao] = (somaRef[r.refeicao] ?? 0) + r.valor;
      contRef[r.refeicao] = (contRef[r.refeicao] ?? 0) + 1;
    }

    return _Stats(
      total: lista.length,
      normal: norm, alto: alt, muitoAlto: mAlto,
      menor: minV, maior: maxV,
      media: soma / lista.length,
      mediaPorRefeicao: {
        for (final k in somaRef.keys) k: somaRef[k]! / contRef[k]!,
      },
    );
  }
}

class _Stats {
  final int total, normal, alto, muitoAlto, menor, maior;
  final double media;
  final Map<String, double> mediaPorRefeicao;

  const _Stats({
    required this.total,
    required this.normal, required this.alto, required this.muitoAlto,
    required this.menor,  required this.maior, required this.media,
    required this.mediaPorRefeicao,
  });
}
