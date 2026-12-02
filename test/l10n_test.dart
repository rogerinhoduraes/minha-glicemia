import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:minha_glicemia/l10n/l10n.dart';

void main() {
  setUpAll(() => initializeDateFormatting());

  test('idioma sem tradução cai para inglês', () {
    final suportados = AppLocalizations.supportedLocales;
    expect(L10n.resolver(const Locale('fr', 'FR'), suportados), const Locale('en'));
    expect(L10n.resolver(const Locale('pt', 'PT'), suportados).languageCode, 'pt');
    expect(L10n.resolver(const Locale('es', 'MX'), suportados).languageCode, 'es');
  });

  test('datas seguem o país do aparelho quando o idioma é o mesmo', () {
    final dia = DateTime(2026, 12, 2);
    expect(DateFormat.yMd(L10n.formato(const Locale('en'), const Locale('en', 'GB'))).format(dia),
        '02/12/2026');
    expect(DateFormat.yMd(L10n.formato(const Locale('en'), const Locale('en', 'US'))).format(dia),
        '12/2/2026');
    expect(L10n.formato(const Locale('pt'), const Locale('pt', 'BR')), 'pt_BR');
    // Idioma do aparelho sem tradução: formato do idioma do app.
    expect(L10n.formato(const Locale('en'), const Locale('fr', 'FR')), 'en');
    // Região sem dados próprios cai para o idioma.
    expect(L10n.formato(const Locale('es'), const Locale('es', 'ZZ')), 'es');
  });
}
