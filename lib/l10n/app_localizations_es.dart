// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Minha Glicemia';

  @override
  String get cancelar => 'Cancelar';

  @override
  String get salvar => 'Guardar';

  @override
  String get remover => 'Eliminar';

  @override
  String get alterar => 'Cambiar';

  @override
  String get apagar => 'Borrar';

  @override
  String get confirmar => 'Confirmar';

  @override
  String get tentarNovamente => 'Intentar de nuevo';

  @override
  String erroDetalhe(String erro) {
    return 'Error: $erro';
  }

  @override
  String get nivelNormal => 'Normal';

  @override
  String get nivelAlto => 'Alto';

  @override
  String get nivelMuitoAlto => 'Muy alto';

  @override
  String faixaNormal(String limite) {
    return '< $limite';
  }

  @override
  String faixaAlto(String inicio, String fim) {
    return '$inicio–$fim';
  }

  @override
  String faixaMuitoAlto(String limite) {
    return '≥ $limite';
  }

  @override
  String get nenhumaMedicao => 'Aún no hay mediciones';

  @override
  String valorInvalido(String min, String max, String unidade) {
    return 'Introduce un valor válido ($min–$max $unidade)';
  }

  @override
  String get selecioneRefeicao => 'Selecciona una comida';

  @override
  String get registroSalvo => '¡Registro guardado!';

  @override
  String get erroSalvar => 'No se pudo guardar. Inténtalo de nuevo.';

  @override
  String get editarRegistro => 'Editar registro';

  @override
  String get novaMedicao => 'Nueva medición';

  @override
  String get salvarAlteracoes => 'Guardar cambios';

  @override
  String get salvarRegistro => 'Guardar registro';

  @override
  String get refeicao => 'Comida';

  @override
  String get nenhumaRefeicao => 'No hay comidas registradas';

  @override
  String get apagarRegistro => '¿Borrar registro?';

  @override
  String get historico => 'Historial';

  @override
  String get erroHistorico => 'No se pudo cargar el historial.';

  @override
  String get faixasEFonte => 'Rangos y fuente';

  @override
  String get faixasTitulo => 'Rangos de glucemia';

  @override
  String get fonte => 'Fuente';

  @override
  String get fonteFaixasTitulo =>
      'Directriz de la Sociedad Brasileña de Diabetes, ed. 2026 — Diagnóstico de diabetes mellitus';

  @override
  String get tabela1 => 'Tabla 1';

  @override
  String get fonteFaixasAviso =>
      'Rangos de referencia solo informativos. No sustituyen la evaluación de tu médico, que puede fijar metas diferentes para ti.';

  @override
  String get tabInicio => 'Inicio';

  @override
  String get tabRelatorio => 'Informe';

  @override
  String get tabMais => 'Más';

  @override
  String get compraIndisponivel =>
      'Compra no disponible en este momento. Inténtalo más tarde.';

  @override
  String get compraErro => 'No se pudo iniciar la compra.';

  @override
  String get comprasRestauradas => 'Compras restauradas.';

  @override
  String get restaurarErro => 'No se pudieron restaurar las compras.';

  @override
  String get excluirContaTitulo => '¿Eliminar cuenta?';

  @override
  String get excluirContaTexto =>
      'Todos tus registros, comidas y datos del paciente se borrarán de forma permanente. Esta acción no se puede deshacer.';

  @override
  String get excluir => 'Eliminar';

  @override
  String get senhaIncorretaNadaApagado =>
      'Contraseña incorrecta. No se borró nada.';

  @override
  String get contaDiferente =>
      'Inicia sesión con la misma cuenta que usas en la app. No se borró nada.';

  @override
  String get reloginNecessario =>
      'Por seguridad, cierra sesión, vuelve a iniciarla y repite la eliminación.';

  @override
  String get excluirErro =>
      'No se pudo eliminar la cuenta. Inténtalo de nuevo.';

  @override
  String get confirmeSenha => 'Confirma tu contraseña';

  @override
  String get maisPaciente => 'Datos del paciente';

  @override
  String get maisRefeicoes => 'Tipos de comida';

  @override
  String get maisFaixas => 'Rangos de glucemia y fuente';

  @override
  String get maisPrivacidade => 'Política de privacidad';

  @override
  String get maisPrivacidadeAnuncios => 'Privacidad de los anuncios';

  @override
  String get maisRemoverAnuncios => 'Quitar anuncios';

  @override
  String get maisCupom => 'Canjear código';

  @override
  String get maisRestaurar => 'Restaurar compras';

  @override
  String get maisUnidade => 'Unidad de glucemia';

  @override
  String get sair => 'Cerrar sesión';

  @override
  String get excluirConta => 'Eliminar cuenta';

  @override
  String get erroEmailNaoCadastrado => 'Correo no registrado.';

  @override
  String get erroSenhaIncorreta => 'Contraseña incorrecta.';

  @override
  String get erroEmailEmUso => 'Correo ya registrado. Inicia sesión.';

  @override
  String get erroSenhaFraca => 'Contraseña muy débil (mínimo 6 caracteres).';

  @override
  String get erroEmailInvalido => 'Correo no válido.';

  @override
  String get erroSemInternet => 'Sin conexión a internet.';

  @override
  String get erroMuitasTentativas =>
      'Demasiados intentos. Inténtalo más tarde.';

  @override
  String get erroAutenticar => 'Error al iniciar sesión. Inténtalo de nuevo.';

  @override
  String get erroGoogle => 'Error al iniciar sesión con Google.';

  @override
  String get erroApple => 'Error al iniciar sesión con Apple.';

  @override
  String get digiteEmailRedefinir =>
      'Escribe tu correo antes de restablecer la contraseña.';

  @override
  String emailRedefinicaoEnviado(String email) {
    return 'Correo de restablecimiento enviado a $email.';
  }

  @override
  String get erroEnviarEmail => 'No se pudo enviar el correo.';

  @override
  String get slogan => 'Controla tu glucemia con facilidad';

  @override
  String get entrar => 'Iniciar sesión';

  @override
  String get criarConta => 'Crear cuenta';

  @override
  String get email => 'Correo';

  @override
  String get senha => 'Contraseña';

  @override
  String get informeEmail => 'Introduce tu correo';

  @override
  String get emailInvalido => 'Correo no válido';

  @override
  String get informeSenha => 'Introduce tu contraseña';

  @override
  String get minimo6 => 'Mínimo 6 caracteres';

  @override
  String get esqueciSenha => 'Olvidé mi contraseña';

  @override
  String get ou => 'o';

  @override
  String get continuarGoogle => 'Continuar con Google';

  @override
  String get continuarApple => 'Continuar con Apple';

  @override
  String get dadosSalvos => '¡Datos guardados!';

  @override
  String idadeAnos(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n años',
      one: '1 año',
    );
    return '$_temp0';
  }

  @override
  String get nomeCompleto => 'Nombre completo';

  @override
  String get informeNome => 'Introduce el nombre';

  @override
  String get pesoKg => 'Peso (kg)';

  @override
  String get pesoInvalido => 'Peso no válido';

  @override
  String idadeValor(String idade) {
    return 'Edad: $idade';
  }

  @override
  String get erroCamera => 'No se pudo usar la cámara o la galería.';

  @override
  String get escolherGaleria => 'Elegir de la galería';

  @override
  String get tirarFoto => 'Tomar foto';

  @override
  String get removerFoto => 'Quitar foto';

  @override
  String get alterarFoto => 'Cambiar foto del paciente';

  @override
  String get dataNascimento => 'Fecha de nacimiento';

  @override
  String get removerRefeicao => '¿Eliminar comida?';

  @override
  String horarioDe(String nome) {
    return 'Horario — $nome';
  }

  @override
  String horarioAtual(String horario) {
    return 'Horario actual: $horario';
  }

  @override
  String get horarioLembrete => 'Hora del recordatorio';

  @override
  String get novaRefeicaoHint => 'Nueva comida...';

  @override
  String get definirHorario => 'Fijar horario';

  @override
  String get refeicaoJejum => 'En ayunas';

  @override
  String get refeicaoPosJejum => '2h después del desayuno';

  @override
  String get refeicaoAlmoco => 'Almuerzo';

  @override
  String get refeicaoPosAlmoco => '2h después del almuerzo';

  @override
  String get refeicaoCafeTarde => 'Merienda';

  @override
  String get refeicaoJantar => 'Cena';

  @override
  String get erroPdf => 'No se pudo generar el PDF.';

  @override
  String get exportarPdf => 'Exportar PDF';

  @override
  String get de => 'Desde';

  @override
  String get ate => 'Hasta';

  @override
  String get erroDados => 'No se pudieron cargar los datos.';

  @override
  String get nenhumaMedicaoPeriodo =>
      'No hay mediciones en el período seleccionado.';

  @override
  String get periodoAnalisado => 'Período analizado';

  @override
  String get inicio => 'Inicio';

  @override
  String get fim => 'Fin';

  @override
  String get total => 'Total';

  @override
  String medicoes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n mediciones',
      one: '1 medición',
    );
    return '$_temp0';
  }

  @override
  String get resumoGeral => 'Resumen general';

  @override
  String get media => 'Promedio';

  @override
  String get menor => 'Mínimo';

  @override
  String get maior => 'Máximo';

  @override
  String get distribuicaoNivel => 'Distribución por nivel';

  @override
  String get evolucao => 'Evolución de las mediciones';

  @override
  String get mediaPorRefeicao => 'Promedio por comida';

  @override
  String get pdfTitulo => 'Informe de glucemia';

  @override
  String get pdfNenhumaMedicao => 'No hay mediciones en el período.';

  @override
  String pdfPeriodo(String periodo) {
    return 'Período: $periodo';
  }

  @override
  String pdfGeradoEm(String data) {
    return 'Generado el: $data';
  }

  @override
  String get pdfHistorico => 'Historial de mediciones';

  @override
  String pdfPagina(int n) {
    return 'Página $n';
  }

  @override
  String pdfIdade(String idade) {
    return 'Edad: $idade';
  }

  @override
  String pdfPeso(String peso) {
    return 'Peso: $peso kg';
  }

  @override
  String get pdfPaciente => 'Paciente:';

  @override
  String pdfTotalMedicoes(int n) {
    return 'Total de mediciones en el período: $n';
  }

  @override
  String pdfFaixaMuitoAlto(String limite) {
    return '$limite o más';
  }

  @override
  String get pdfNivel => 'Nivel';

  @override
  String get pdfData => 'Fecha';

  @override
  String get pdfHora => 'Hora';

  @override
  String get pdfValor => 'Valor';

  @override
  String get notifTitulo => 'Hora de medir la glucemia';

  @override
  String notifCorpo(String refeicao) {
    return '$refeicao — registra tu medición ahora';
  }

  @override
  String get notifCanal => 'Recordatorios de glucemia';

  @override
  String get notifCanalDescricao => 'Recordatorios para medir la glucemia';
}
