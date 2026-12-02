import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum UnidadeGlicemia { mgdl, mmol }

/// Unidade de exibição da glicemia. Os valores são sempre gravados em mg/dL
/// inteiro; a conversão acontece só na entrada e na exibição.
class UnidadeService {
  static const _chave = 'unidade_glicemia';
  static const _fator = 18.0; // 1 mmol/L ≈ 18 mg/dL

  /// Regiões onde mmol/L é a unidade usual (padrão só para quem nunca escolheu).
  static const _regioesMmol = {
    'GB', 'IE', 'CA', 'AU', 'NZ', 'ZA', 'NL', 'SE', 'NO', 'DK', 'FI', 'IS',
    'CZ', 'SK', 'HU', 'EE', 'LV', 'LT', 'SI', 'HR', 'CH', 'RU', 'UA', 'KZ',
    'CN', 'HK', 'SG', 'MY',
  };

  static final atual = ValueNotifier<UnidadeGlicemia>(UnidadeGlicemia.mgdl);

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final salvo = prefs.getString(_chave);
    if (salvo != null) {
      atual.value = UnidadeGlicemia.values.byName(salvo);
      return;
    }
    final regiao = WidgetsBinding.instance.platformDispatcher.locale.countryCode;
    atual.value = _regioesMmol.contains(regiao)
        ? UnidadeGlicemia.mmol
        : UnidadeGlicemia.mgdl;
  }

  static Future<void> definir(UnidadeGlicemia u) async {
    atual.value = u;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_chave, u.name);
  }

  /// Registra o widget para redesenhar quando a unidade mudar.
  static void observar(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<UnidadeScope>();

  static bool get emMmol => atual.value == UnidadeGlicemia.mmol;

  static String get sufixo => emMmol ? 'mmol/L' : 'mg/dL';

  /// Número formatado na unidade atual, sem sufixo (ex.: "126" ou "7,0").
  static String numero(num mgdl) {
    if (!emMmol) return mgdl.round().toString();
    return NumberFormat('0.0').format(mgdl / _fator);
  }

  /// Valor com sufixo (ex.: "126 mg/dL").
  static String comUnidade(num mgdl) => '${numero(mgdl)} $sufixo';

  /// Converte o texto digitado (na unidade atual) para mg/dL inteiro.
  /// Aceita vírgula ou ponto como separador decimal.
  static int? paraMgdl(String texto) {
    final v = double.tryParse(texto.trim().replaceAll(',', '.'));
    if (v == null) return null;
    return (emMmol ? v * _fator : v).round();
  }

  // Limites das faixas (mg/dL): normal < 140, alto 140–199, muito alto ≥ 200.
  static String get limiteAlto => numero(140);
  static String get limiteMuitoAlto => numero(200);
  /// Último valor da faixa "alto" na unidade atual (199 mg/dL ou 11,0 mmol/L).
  static String get fimAlto => emMmol
      ? NumberFormat('0.0').format(((200 / _fator) * 10).round() / 10 - 0.1)
      : '199';

  /// Texto para preencher o campo ao editar um registro.
  static String paraCampo(int mgdl) => numero(mgdl);
}

/// Faz os widgets que chamam [UnidadeService.observar] redesenharem quando a
/// unidade muda.
class UnidadeScope extends InheritedNotifier<ValueNotifier<UnidadeGlicemia>> {
  UnidadeScope({super.key, required super.child})
      : super(notifier: UnidadeService.atual);
}
