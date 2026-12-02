import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:minha_glicemia/services/unidade_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    Intl.defaultLocale = 'pt';
  });

  test('mg/dL mostra inteiro e grava o valor digitado', () async {
    await UnidadeService.definir(UnidadeGlicemia.mgdl);
    expect(UnidadeService.comUnidade(126), '126 mg/dL');
    expect(UnidadeService.paraMgdl('126'), 126);
    expect(UnidadeService.fimAlto, '199');
  });

  test('mmol/L converte na exibição e na entrada, com vírgula ou ponto', () async {
    await UnidadeService.definir(UnidadeGlicemia.mmol);
    expect(UnidadeService.comUnidade(126), '7,0 mmol/L');
    expect(UnidadeService.paraMgdl('7,0'), 126);
    expect(UnidadeService.paraMgdl('7.0'), 126);
    expect(UnidadeService.limiteAlto, '7,8');
    expect(UnidadeService.fimAlto, '11,0');
    expect(UnidadeService.limiteMuitoAlto, '11,1');
  });

  test('em inglês o separador decimal é ponto', () async {
    Intl.defaultLocale = 'en';
    await UnidadeService.definir(UnidadeGlicemia.mmol);
    expect(UnidadeService.numero(100), '5.6');
  });

  test('a escolha fica salva', () async {
    await UnidadeService.definir(UnidadeGlicemia.mmol);
    UnidadeService.atual.value = UnidadeGlicemia.mgdl;
    await UnidadeService.init();
    expect(UnidadeService.atual.value, UnidadeGlicemia.mmol);
  });
}
