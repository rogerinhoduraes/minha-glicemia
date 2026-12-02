// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Minha Glicemia';

  @override
  String get cancelar => 'Cancel';

  @override
  String get salvar => 'Save';

  @override
  String get remover => 'Remove';

  @override
  String get alterar => 'Change';

  @override
  String get apagar => 'Delete';

  @override
  String get confirmar => 'Confirm';

  @override
  String get tentarNovamente => 'Try again';

  @override
  String erroDetalhe(String erro) {
    return 'Error: $erro';
  }

  @override
  String get nivelNormal => 'Normal';

  @override
  String get nivelAlto => 'High';

  @override
  String get nivelMuitoAlto => 'Very high';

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
  String get nenhumaMedicao => 'No readings yet';

  @override
  String valorInvalido(String min, String max, String unidade) {
    return 'Enter a valid value ($min–$max $unidade)';
  }

  @override
  String get selecioneRefeicao => 'Select a meal';

  @override
  String get registroSalvo => 'Reading saved!';

  @override
  String get erroSalvar => 'Could not save. Please try again.';

  @override
  String get editarRegistro => 'Edit Reading';

  @override
  String get novaMedicao => 'New Reading';

  @override
  String get salvarAlteracoes => 'Save changes';

  @override
  String get salvarRegistro => 'Save reading';

  @override
  String get refeicao => 'Meal';

  @override
  String get nenhumaRefeicao => 'No meals added';

  @override
  String get apagarRegistro => 'Delete reading?';

  @override
  String get historico => 'History';

  @override
  String get erroHistorico => 'Could not load the history.';

  @override
  String get faixasEFonte => 'Ranges and source';

  @override
  String get faixasTitulo => 'Glucose ranges';

  @override
  String get fonte => 'Source';

  @override
  String get fonteFaixasTitulo =>
      'Brazilian Diabetes Society Guideline, 2026 ed. — Diagnosis of diabetes mellitus';

  @override
  String get tabela1 => 'Table 1';

  @override
  String get fonteFaixasAviso =>
      'Reference ranges for information only. They do not replace your doctor\'s assessment, and your doctor may set different targets for you.';

  @override
  String get tabInicio => 'Home';

  @override
  String get tabRelatorio => 'Report';

  @override
  String get tabMais => 'More';

  @override
  String get compraIndisponivel =>
      'Purchase unavailable right now. Please try again later.';

  @override
  String get compraErro => 'Could not start the purchase.';

  @override
  String get comprasRestauradas => 'Purchases restored.';

  @override
  String get restaurarErro => 'Could not restore purchases.';

  @override
  String get excluirContaTitulo => 'Delete account?';

  @override
  String get excluirContaTexto =>
      'All your readings, meals and patient details will be permanently deleted. This cannot be undone.';

  @override
  String get excluir => 'Delete';

  @override
  String get senhaIncorretaNadaApagado =>
      'Wrong password. Nothing was deleted.';

  @override
  String get contaDiferente =>
      'Sign in with the same account you use in the app. Nothing was deleted.';

  @override
  String get reloginNecessario =>
      'For security, sign out, sign in again and repeat the deletion.';

  @override
  String get excluirErro => 'Could not delete the account. Please try again.';

  @override
  String get confirmeSenha => 'Confirm your password';

  @override
  String get maisPaciente => 'Patient Details';

  @override
  String get maisRefeicoes => 'Meal Types';

  @override
  String get maisFaixas => 'Glucose ranges and source';

  @override
  String get maisPrivacidade => 'Privacy Policy';

  @override
  String get maisPrivacidadeAnuncios => 'Ad privacy';

  @override
  String get maisRemoverAnuncios => 'Remove ads';

  @override
  String get maisCupom => 'Redeem code';

  @override
  String get maisRestaurar => 'Restore purchases';

  @override
  String get maisUnidade => 'Glucose unit';

  @override
  String get sair => 'Sign out';

  @override
  String get excluirConta => 'Delete account';

  @override
  String get erroEmailNaoCadastrado => 'Email not registered.';

  @override
  String get erroSenhaIncorreta => 'Wrong password.';

  @override
  String get erroEmailEmUso => 'Email already registered. Please sign in.';

  @override
  String get erroSenhaFraca => 'Password too weak (at least 6 characters).';

  @override
  String get erroEmailInvalido => 'Invalid email.';

  @override
  String get erroSemInternet => 'No internet connection.';

  @override
  String get erroMuitasTentativas => 'Too many attempts. Please try later.';

  @override
  String get erroAutenticar => 'Sign-in error. Please try again.';

  @override
  String get erroGoogle => 'Could not sign in with Google.';

  @override
  String get erroApple => 'Could not sign in with Apple.';

  @override
  String get digiteEmailRedefinir =>
      'Enter your email before resetting the password.';

  @override
  String emailRedefinicaoEnviado(String email) {
    return 'Reset email sent to $email.';
  }

  @override
  String get erroEnviarEmail => 'Could not send the email.';

  @override
  String get slogan => 'Track your blood glucose with ease';

  @override
  String get entrar => 'Sign in';

  @override
  String get criarConta => 'Create account';

  @override
  String get email => 'Email';

  @override
  String get senha => 'Password';

  @override
  String get informeEmail => 'Enter your email';

  @override
  String get emailInvalido => 'Invalid email';

  @override
  String get informeSenha => 'Enter your password';

  @override
  String get minimo6 => 'At least 6 characters';

  @override
  String get esqueciSenha => 'Forgot password';

  @override
  String get ou => 'or';

  @override
  String get continuarGoogle => 'Continue with Google';

  @override
  String get continuarApple => 'Continue with Apple';

  @override
  String get dadosSalvos => 'Details saved!';

  @override
  String idadeAnos(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n years',
      one: '1 year',
    );
    return '$_temp0';
  }

  @override
  String get nomeCompleto => 'Full name';

  @override
  String get informeNome => 'Enter the name';

  @override
  String get pesoKg => 'Weight (kg)';

  @override
  String get pesoInvalido => 'Invalid weight';

  @override
  String idadeValor(String idade) {
    return 'Age: $idade';
  }

  @override
  String get erroCamera => 'Could not use the camera or the gallery.';

  @override
  String get escolherGaleria => 'Choose from gallery';

  @override
  String get tirarFoto => 'Take photo';

  @override
  String get removerFoto => 'Remove photo';

  @override
  String get alterarFoto => 'Change patient photo';

  @override
  String get dataNascimento => 'Date of birth';

  @override
  String get removerRefeicao => 'Remove meal?';

  @override
  String horarioDe(String nome) {
    return 'Time — $nome';
  }

  @override
  String horarioAtual(String horario) {
    return 'Current time: $horario';
  }

  @override
  String get horarioLembrete => 'Reminder time';

  @override
  String get novaRefeicaoHint => 'New meal...';

  @override
  String get definirHorario => 'Set time';

  @override
  String get refeicaoJejum => 'Fasting';

  @override
  String get refeicaoPosJejum => '2h after breakfast';

  @override
  String get refeicaoAlmoco => 'Lunch';

  @override
  String get refeicaoPosAlmoco => '2h after lunch';

  @override
  String get refeicaoCafeTarde => 'Afternoon snack';

  @override
  String get refeicaoJantar => 'Dinner';

  @override
  String get erroPdf => 'Could not create the PDF.';

  @override
  String get exportarPdf => 'Export PDF';

  @override
  String get de => 'From';

  @override
  String get ate => 'To';

  @override
  String get erroDados => 'Could not load the data.';

  @override
  String get nenhumaMedicaoPeriodo => 'No readings in the selected period.';

  @override
  String get periodoAnalisado => 'Period analyzed';

  @override
  String get inicio => 'Start';

  @override
  String get fim => 'End';

  @override
  String get total => 'Total';

  @override
  String medicoes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n readings',
      one: '1 reading',
    );
    return '$_temp0';
  }

  @override
  String get resumoGeral => 'Overview';

  @override
  String get media => 'Average';

  @override
  String get menor => 'Lowest';

  @override
  String get maior => 'Highest';

  @override
  String get distribuicaoNivel => 'Distribution by level';

  @override
  String get evolucao => 'Readings over time';

  @override
  String get mediaPorRefeicao => 'Average by meal';

  @override
  String get pdfTitulo => 'Blood Glucose Report';

  @override
  String get pdfNenhumaMedicao => 'No readings in the period.';

  @override
  String pdfPeriodo(String periodo) {
    return 'Period: $periodo';
  }

  @override
  String pdfGeradoEm(String data) {
    return 'Created on: $data';
  }

  @override
  String get pdfHistorico => 'Reading History';

  @override
  String pdfPagina(int n) {
    return 'Page $n';
  }

  @override
  String pdfIdade(String idade) {
    return 'Age: $idade';
  }

  @override
  String pdfPeso(String peso) {
    return 'Weight: $peso kg';
  }

  @override
  String get pdfPaciente => 'Patient:';

  @override
  String pdfTotalMedicoes(int n) {
    return 'Total readings in the period: $n';
  }

  @override
  String pdfFaixaMuitoAlto(String limite) {
    return '$limite or more';
  }

  @override
  String get pdfNivel => 'Level';

  @override
  String get pdfData => 'Date';

  @override
  String get pdfHora => 'Time';

  @override
  String get pdfValor => 'Value';

  @override
  String get notifTitulo => 'Time to check your glucose';

  @override
  String notifCorpo(String refeicao) {
    return '$refeicao — log your reading now';
  }

  @override
  String get notifCanal => 'Glucose Reminders';

  @override
  String get notifCanalDescricao => 'Reminders to check your glucose';
}
