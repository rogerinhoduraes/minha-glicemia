import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../models/registro_glicemia.dart';
import 'app_localizations.dart';

export 'app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get t => AppLocalizations.of(this);
}

/// Idioma em uso, para código sem BuildContext (PDF, notificações, serviços).
class L10n {
  static AppLocalizations atual = lookupAppLocalizations(const Locale('pt'));

  /// Idioma do aparelho se suportado; senão, inglês.
  static Locale resolver(Locale? aparelho, Iterable<Locale> suportados) {
    for (final l in suportados) {
      if (l.languageCode == aparelho?.languageCode) return l;
    }
    return const Locale('en');
  }

  /// Chamado pelo MaterialApp sempre que o idioma resolvido muda.
  static void definir(BuildContext context) {
    atual = AppLocalizations.of(context);
    Intl.defaultLocale = formato(Localizations.localeOf(context),
        WidgetsBinding.instance.platformDispatcher.locale);
  }

  /// Formato de datas e números: o do país do aparelho (ex.: en_GB → 02/12/2026)
  /// quando o idioma coincide com o do app; senão, o do idioma do app.
  static String formato(Locale app, Locale aparelho) {
    if (aparelho.languageCode == app.languageCode) {
      final regional = Intl.verifiedLocale(
          aparelho.toLanguageTag().replaceAll('-', '_'), DateFormat.localeExists,
          onFailure: (_) => null);
      if (regional != null) return regional;
    }
    return Intl.canonicalizedLocale(app.toLanguageTag());
  }

  /// Nomes das refeições padrão no idioma atual, por chave.
  static Map<String, String> get refeicoesPadrao => {
        'jejum': atual.refeicaoJejum,
        'pos_jejum': atual.refeicaoPosJejum,
        'almoco': atual.refeicaoAlmoco,
        'pos_almoco': atual.refeicaoPosAlmoco,
        'cafe_tarde': atual.refeicaoCafeTarde,
        'jantar': atual.refeicaoJantar,
      };

  static String nivel(NivelGlicemia n) => switch (n) {
        NivelGlicemia.normal => atual.nivelNormal,
        NivelGlicemia.alto => atual.nivelAlto,
        NivelGlicemia.muitoAlto => atual.nivelMuitoAlto,
      };
}
