import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../l10n/l10n.dart';
import '../models/registro_glicemia.dart';
import '../services/analytics_service.dart';
import '../services/glicemia_service.dart';
import '../services/unidade_service.dart';
import 'fonte_faixas.dart';

class ListaHistorico extends StatelessWidget {
  final GlicemiaService service;
  final void Function(RegistroGlicemia) onEditar;

  const ListaHistorico({super.key, required this.service, required this.onEditar});

  static Color nivelCor(NivelGlicemia n) => switch (n) {
    NivelGlicemia.normal    => const Color(0xFF059669),
    NivelGlicemia.alto      => const Color(0xFFD97706),
    NivelGlicemia.muitoAlto => const Color(0xFFDC2626),
  };

  static Color nivelFundo(NivelGlicemia n) => switch (n) {
    NivelGlicemia.normal    => const Color(0xFFECFDF5),
    NivelGlicemia.alto      => const Color(0xFFFFFBEB),
    NivelGlicemia.muitoAlto => const Color(0xFFFEF2F2),
  };

  static String nivelLabel(NivelGlicemia n) => L10n.nivel(n);

  Future<void> _deletar(BuildContext context, RegistroGlicemia r) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.t.apagarRegistro,
            style: GoogleFonts.nunitoSans(fontWeight: FontWeight.w800)),
        content: Text('${r.refeicao} — ${UnidadeService.comUnidade(r.valor)}'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false),
              child: Text(context.t.cancelar)),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: const Color(0xFFEF4444)),
            child: Text(context.t.apagar),
          ),
        ],
      ),
    );
    if (ok == true) {
      await service.deletar(r.id!);
      AnalyticsService.logMedicaoExcluida();
    }
  }

  @override
  Widget build(BuildContext context) {
    UnidadeService.observar(context);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 12, 2),
            child: Row(children: [
              Text(context.t.historico,
                style: GoogleFonts.nunitoSans(
                  fontSize: 16, fontWeight: FontWeight.w800,
                  color: const Color(0xFF1A1917))),
              const Spacer(),
              const FonteFaixasLink(),
            ]),
          ),
          Expanded(
            child: StreamBuilder<List<RegistroGlicemia>>(
              stream: service.ultimosRegistros(),
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snap.hasError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.cloud_off_outlined,
                              size: 36, color: Color(0xFF9B9590)),
                          const SizedBox(height: 12),
                          Text(context.t.erroHistorico,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.nunitoSans(
                                  fontSize: 14, color: const Color(0xFF6B6860))),
                        ],
                      ),
                    ),
                  );
                }
                final registros = snap.data ?? [];
                if (registros.isEmpty) {
                  return Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.monitor_heart_outlined,
                              size: 48, color: Colors.grey.shade300),
                          const SizedBox(height: 12),
                          Text(context.t.nenhumaMedicao,
                            style: GoogleFonts.nunitoSans(
                              fontSize: 15, color: const Color(0xFF94A3B8))),
                        ],
                      ),
                    ),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                  itemCount: registros.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, i) => _ItemRegistro(
                    registro: registros[i],
                    onEditar: () => onEditar(registros[i]),
                    onDeletar: () => _deletar(context, registros[i]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ItemRegistro extends StatelessWidget {
  final RegistroGlicemia registro;
  final VoidCallback onEditar;
  final VoidCallback onDeletar;

  const _ItemRegistro({
    required this.registro,
    required this.onEditar,
    required this.onDeletar,
  });

  @override
  Widget build(BuildContext context) {
    final r    = registro;
    final cor  = ListaHistorico.nivelCor(r.nivel);
    final fundo = ListaHistorico.nivelFundo(r.nivel);
    final label = ListaHistorico.nivelLabel(r.nivel);
    final hora  = DateFormat.Hm().format(r.dataHora);
    final data  = DateFormat.Md().format(r.dataHora);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(r.refeicao,
                    style: GoogleFonts.nunitoSans(
                      fontSize: 15, fontWeight: FontWeight.w800,
                      color: const Color(0xFF0F172A))),
                  const SizedBox(height: 2),
                  Row(children: [
                    Icon(Icons.access_time, size: 12, color: Colors.grey.shade400),
                    const SizedBox(width: 4),
                    Text('$data · $hora',
                      style: GoogleFonts.nunitoSans(
                        fontSize: 12, color: const Color(0xFF94A3B8))),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: fundo, borderRadius: BorderRadius.circular(20)),
                      child: Text(label,
                        style: GoogleFonts.nunitoSans(
                          fontSize: 13, fontWeight: FontWeight.w700, color: cor)),
                    ),
                  ]),
                ],
              ),
            ),
            Text(UnidadeService.numero(r.valor),
              style: GoogleFonts.nunitoSans(
                fontSize: 36, fontWeight: FontWeight.w900, color: cor)),
            const SizedBox(width: 4),
            Column(
              children: [
                _Acao(icon: Icons.edit_outlined,
                    color: const Color(0xFF2563EB), onTap: onEditar),
                const SizedBox(height: 6),
                _Acao(icon: Icons.delete_outline,
                    color: const Color(0xFFEF4444), onTap: onDeletar),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Acao extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _Acao({required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44, height: 44,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, size: 20, color: color),
      ),
    );
  }
}
