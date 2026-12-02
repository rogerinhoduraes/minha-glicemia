import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../l10n/l10n.dart';
import '../services/ads_service.dart';
import '../services/auth_service.dart';
import '../services/compra_service.dart';
import '../services/foto_perfil_service.dart';
import '../services/glicemia_service.dart';
import '../services/unidade_service.dart';
import '../widgets/ad_banner.dart';
import '../widgets/fonte_faixas.dart';
import 'home_screen.dart';
import 'paciente_screen.dart';
import 'refeicao_screen.dart';
import 'relatorio_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final _service = GlicemiaService();
  final _auth    = AuthService();
  int _tabIndex  = 0;

  @override
  void initState() {
    super.initState();
    _service.garantirRefeicoesIniciais(nomes: L10n.refeicoesPadrao);
    WidgetsBinding.instance.addPostFrameCallback((_) => AdsService.init());
  }

  void _onTabTap(int index) {
    if (index == 2) {
      _abrirMais();
      setState(() {}); // keep selection on current tab
      return;
    }
    setState(() => _tabIndex = index);
  }

  void _abrirMais() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFFAFAF8),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => _MaisSheet(
        service: _service,
        onSignOut: () => _auth.signOut(),
        onDeleteAccount: _excluirConta,
        onComprar: _comprar,
        onRestaurar: _restaurar,
      ),
    );
  }

  Future<void> _comprar() async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      if (!await CompraService.comprar()) {
        messenger.showSnackBar(SnackBar(content: Text(L10n.atual.compraIndisponivel)));
      }
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(L10n.atual.compraErro)));
    }
  }

  Future<void> _restaurar() async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await CompraService.restaurar();
      messenger.showSnackBar(SnackBar(content: Text(L10n.atual.comprasRestauradas)));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(L10n.atual.restaurarErro)));
    }
  }

  Future<void> _excluirConta() async {
    final messenger = ScaffoldMessenger.of(context);
    final t = context.t;
    final confirmou = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(t.excluirContaTitulo),
        content: Text(t.excluirContaTexto),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(t.cancelar)),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(t.excluir,
              style: TextStyle(color: Color(0xFFEF4444)))),
        ],
      ),
    );
    if (confirmou != true) return;
    try {
      await _auth.deleteAccount(() async {
        await _service.deletarTodosDados();
        await FotoPerfilService().remover();
      }, pedirSenha: _pedirSenha);
    } on FirebaseAuthException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(switch (e.code) {
        'wrong-password' || 'invalid-credential' => t.senhaIncorretaNadaApagado,
        'user-mismatch' => t.contaDiferente,
        'requires-recent-login' => t.reloginNecessario,
        _ => t.excluirErro,
      })));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(t.excluirErro)));
    }
  }

  Future<String?> _pedirSenha() {
    final ctrl = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.t.confirmeSenha),
        content: TextField(
          controller: ctrl,
          obscureText: true,
          autofocus: true,
          decoration: InputDecoration(labelText: context.t.senha),
          onSubmitted: (v) => Navigator.pop(ctx, v),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(context.t.cancelar)),
          TextButton(
            onPressed: () => Navigator.pop(ctx, ctrl.text),
            child: Text(context.t.confirmar)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: IndexedStack(
              index: _tabIndex,
              children: [
                HomeScreen(service: _service),
                RelatorioScreen(service: _service, ativo: _tabIndex == 1),
              ],
            ),
          ),
          ValueListenableBuilder<bool>(
            valueListenable: CompraService.semAnuncios,
            builder: (_, semAnuncios, _) =>
                semAnuncios ? const SizedBox.shrink() : const AdBanner(),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: _onTabTap,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.water_drop_outlined),
            selectedIcon: const Icon(Icons.water_drop),
            label: context.t.tabInicio,
          ),
          NavigationDestination(
            icon: const Icon(Icons.bar_chart_outlined),
            selectedIcon: const Icon(Icons.bar_chart),
            label: context.t.tabRelatorio,
          ),
          NavigationDestination(
            icon: const Icon(Icons.more_horiz),
            selectedIcon: const Icon(Icons.more_horiz),
            label: context.t.tabMais,
          ),
        ],
      ),
    );
  }
}

class _MaisSheet extends StatelessWidget {
  final GlicemiaService service;
  final VoidCallback onSignOut;
  final VoidCallback onDeleteAccount;
  final VoidCallback onComprar;
  final VoidCallback onRestaurar;
  const _MaisSheet({
    required this.service,
    required this.onSignOut,
    required this.onDeleteAccount,
    required this.onComprar,
    required this.onRestaurar,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 12, bottom: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFE5E0D8),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.person_outline, color: Color(0xFF2563EB)),
              title: Text(t.maisPaciente,
                style: GoogleFonts.nunitoSans(fontSize: 15, fontWeight: FontWeight.w700)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(
                  builder: (_) => PacienteScreen(service: service)));
              },
            ),
            ListTile(
              leading: const Icon(Icons.restaurant_menu_outlined, color: Color(0xFF2563EB)),
              title: Text(t.maisRefeicoes,
                style: GoogleFonts.nunitoSans(fontSize: 15, fontWeight: FontWeight.w700)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(
                  builder: (_) => RefeicaoScreen(service: service)));
              },
            ),
            ListTile(
              leading: const Icon(Icons.menu_book_outlined, color: Color(0xFF2563EB)),
              title: Text(t.maisFaixas,
                style: GoogleFonts.nunitoSans(fontSize: 15, fontWeight: FontWeight.w700)),
              onTap: () => mostrarFonteFaixas(context),
            ),
            ListTile(
              leading: const Icon(Icons.straighten, color: Color(0xFF2563EB)),
              title: Text(t.maisUnidade,
                style: GoogleFonts.nunitoSans(fontSize: 15, fontWeight: FontWeight.w700)),
              trailing: ValueListenableBuilder(
                valueListenable: UnidadeService.atual,
                builder: (context, unidade, _) => SegmentedButton<UnidadeGlicemia>(
                  showSelectedIcon: false,
                  style: const ButtonStyle(visualDensity: VisualDensity.compact),
                  segments: const [
                    ButtonSegment(value: UnidadeGlicemia.mgdl, label: Text('mg/dL')),
                    ButtonSegment(value: UnidadeGlicemia.mmol, label: Text('mmol/L')),
                  ],
                  selected: {unidade},
                  onSelectionChanged: (s) => UnidadeService.definir(s.first),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.privacy_tip_outlined, color: Color(0xFF2563EB)),
              title: Text(t.maisPrivacidade,
                style: GoogleFonts.nunitoSans(fontSize: 15, fontWeight: FontWeight.w700)),
              onTap: () {
                Navigator.pop(context);
                launchUrl(
                  Uri.parse('https://rogerinhoduraes.github.io/minha-glicemia/privacy_policy.html'),
                  mode: LaunchMode.externalApplication);
              },
            ),
            if (AdsService.precisaOpcoesPrivacidade)
              ListTile(
                leading: const Icon(Icons.tune_outlined, color: Color(0xFF2563EB)),
                title: Text(t.maisPrivacidadeAnuncios,
                  style: GoogleFonts.nunitoSans(fontSize: 15, fontWeight: FontWeight.w700)),
                onTap: () {
                  Navigator.pop(context);
                  AdsService.abrirOpcoesPrivacidade();
                },
              ),
            ValueListenableBuilder<bool>(
              valueListenable: CompraService.semAnuncios,
              builder: (context, semAnuncios, _) {
                if (semAnuncios) return const SizedBox.shrink();
                return Column(children: [
                  ValueListenableBuilder(
                    valueListenable: CompraService.produto,
                    builder: (context, produto, _) => ListTile(
                      leading: const Icon(Icons.block, color: Color(0xFF2563EB)),
                      title: Text(t.maisRemoverAnuncios,
                        style: GoogleFonts.nunitoSans(fontSize: 15, fontWeight: FontWeight.w700)),
                      trailing: produto == null
                          ? null
                          : Text(produto.price,
                              style: GoogleFonts.nunitoSans(
                                fontSize: 15, fontWeight: FontWeight.w800,
                                color: const Color(0xFF2563EB))),
                      onTap: () {
                        Navigator.pop(context);
                        onComprar();
                      },
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.redeem_outlined, color: Color(0xFF2563EB)),
                    title: Text(t.maisCupom,
                      style: GoogleFonts.nunitoSans(fontSize: 15, fontWeight: FontWeight.w700)),
                    onTap: () {
                      Navigator.pop(context);
                      CompraService.resgatarCupom();
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.restore, color: Color(0xFF2563EB)),
                    title: Text(t.maisRestaurar,
                      style: GoogleFonts.nunitoSans(fontSize: 15, fontWeight: FontWeight.w700)),
                    onTap: () {
                      Navigator.pop(context);
                      onRestaurar();
                    },
                  ),
                ]);
              },
            ),
            const Divider(indent: 16, endIndent: 16, height: 24),
            ListTile(
              leading: const Icon(Icons.logout, color: Color(0xFFEF4444)),
              title: Text(t.sair,
                style: GoogleFonts.nunitoSans(
                  fontSize: 15, fontWeight: FontWeight.w700,
                  color: const Color(0xFFEF4444))),
              onTap: () {
                Navigator.pop(context);
                onSignOut();
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete_forever_outlined, color: Color(0xFFEF4444)),
              title: Text(t.excluirConta,
                style: GoogleFonts.nunitoSans(
                  fontSize: 15, fontWeight: FontWeight.w700,
                  color: const Color(0xFFEF4444))),
              onTap: () {
                Navigator.pop(context);
                onDeleteAccount();
              },
            ),
          ],
        ),
      ),
    );
  }
}
