import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('pt'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In pt, this message translates to:
  /// **'Minha Glicemia'**
  String get appTitle;

  /// No description provided for @cancelar.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get cancelar;

  /// No description provided for @salvar.
  ///
  /// In pt, this message translates to:
  /// **'Salvar'**
  String get salvar;

  /// No description provided for @remover.
  ///
  /// In pt, this message translates to:
  /// **'Remover'**
  String get remover;

  /// No description provided for @alterar.
  ///
  /// In pt, this message translates to:
  /// **'Alterar'**
  String get alterar;

  /// No description provided for @apagar.
  ///
  /// In pt, this message translates to:
  /// **'Apagar'**
  String get apagar;

  /// No description provided for @confirmar.
  ///
  /// In pt, this message translates to:
  /// **'Confirmar'**
  String get confirmar;

  /// No description provided for @tentarNovamente.
  ///
  /// In pt, this message translates to:
  /// **'Tentar novamente'**
  String get tentarNovamente;

  /// No description provided for @erroDetalhe.
  ///
  /// In pt, this message translates to:
  /// **'Erro: {erro}'**
  String erroDetalhe(String erro);

  /// No description provided for @nivelNormal.
  ///
  /// In pt, this message translates to:
  /// **'Normal'**
  String get nivelNormal;

  /// No description provided for @nivelAlto.
  ///
  /// In pt, this message translates to:
  /// **'Alto'**
  String get nivelAlto;

  /// No description provided for @nivelMuitoAlto.
  ///
  /// In pt, this message translates to:
  /// **'Muito alto'**
  String get nivelMuitoAlto;

  /// No description provided for @faixaNormal.
  ///
  /// In pt, this message translates to:
  /// **'< {limite}'**
  String faixaNormal(String limite);

  /// No description provided for @faixaAlto.
  ///
  /// In pt, this message translates to:
  /// **'{inicio}–{fim}'**
  String faixaAlto(String inicio, String fim);

  /// No description provided for @faixaMuitoAlto.
  ///
  /// In pt, this message translates to:
  /// **'≥ {limite}'**
  String faixaMuitoAlto(String limite);

  /// No description provided for @nenhumaMedicao.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma medição ainda'**
  String get nenhumaMedicao;

  /// No description provided for @valorInvalido.
  ///
  /// In pt, this message translates to:
  /// **'Informe um valor válido ({min}–{max} {unidade})'**
  String valorInvalido(String min, String max, String unidade);

  /// No description provided for @selecioneRefeicao.
  ///
  /// In pt, this message translates to:
  /// **'Selecione uma refeição'**
  String get selecioneRefeicao;

  /// No description provided for @registroSalvo.
  ///
  /// In pt, this message translates to:
  /// **'Registro salvo!'**
  String get registroSalvo;

  /// No description provided for @erroSalvar.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível salvar. Tente novamente.'**
  String get erroSalvar;

  /// No description provided for @editarRegistro.
  ///
  /// In pt, this message translates to:
  /// **'Editar Registro'**
  String get editarRegistro;

  /// No description provided for @novaMedicao.
  ///
  /// In pt, this message translates to:
  /// **'Nova Medição'**
  String get novaMedicao;

  /// No description provided for @salvarAlteracoes.
  ///
  /// In pt, this message translates to:
  /// **'Salvar alterações'**
  String get salvarAlteracoes;

  /// No description provided for @salvarRegistro.
  ///
  /// In pt, this message translates to:
  /// **'Salvar registro'**
  String get salvarRegistro;

  /// No description provided for @refeicao.
  ///
  /// In pt, this message translates to:
  /// **'Refeição'**
  String get refeicao;

  /// No description provided for @nenhumaRefeicao.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma refeição cadastrada'**
  String get nenhumaRefeicao;

  /// No description provided for @apagarRegistro.
  ///
  /// In pt, this message translates to:
  /// **'Apagar registro?'**
  String get apagarRegistro;

  /// No description provided for @historico.
  ///
  /// In pt, this message translates to:
  /// **'Histórico'**
  String get historico;

  /// No description provided for @erroHistorico.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível carregar o histórico.'**
  String get erroHistorico;

  /// No description provided for @faixasEFonte.
  ///
  /// In pt, this message translates to:
  /// **'Faixas e fonte'**
  String get faixasEFonte;

  /// No description provided for @faixasTitulo.
  ///
  /// In pt, this message translates to:
  /// **'Faixas de glicemia'**
  String get faixasTitulo;

  /// No description provided for @fonte.
  ///
  /// In pt, this message translates to:
  /// **'Fonte'**
  String get fonte;

  /// No description provided for @fonteFaixasTitulo.
  ///
  /// In pt, this message translates to:
  /// **'Diretriz da Sociedade Brasileira de Diabetes, ed. 2026 — Diagnóstico de diabetes mellitus'**
  String get fonteFaixasTitulo;

  /// No description provided for @tabela1.
  ///
  /// In pt, this message translates to:
  /// **'Tabela 1'**
  String get tabela1;

  /// No description provided for @fonteFaixasAviso.
  ///
  /// In pt, this message translates to:
  /// **'Faixas de referência informativas. Não substituem a avaliação do seu médico, que pode definir metas diferentes para você.'**
  String get fonteFaixasAviso;

  /// No description provided for @tabInicio.
  ///
  /// In pt, this message translates to:
  /// **'Início'**
  String get tabInicio;

  /// No description provided for @tabRelatorio.
  ///
  /// In pt, this message translates to:
  /// **'Relatório'**
  String get tabRelatorio;

  /// No description provided for @tabMais.
  ///
  /// In pt, this message translates to:
  /// **'Mais'**
  String get tabMais;

  /// No description provided for @compraIndisponivel.
  ///
  /// In pt, this message translates to:
  /// **'Compra indisponível no momento. Tente novamente mais tarde.'**
  String get compraIndisponivel;

  /// No description provided for @compraErro.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível iniciar a compra.'**
  String get compraErro;

  /// No description provided for @comprasRestauradas.
  ///
  /// In pt, this message translates to:
  /// **'Compras restauradas.'**
  String get comprasRestauradas;

  /// No description provided for @restaurarErro.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível restaurar as compras.'**
  String get restaurarErro;

  /// No description provided for @excluirContaTitulo.
  ///
  /// In pt, this message translates to:
  /// **'Excluir conta?'**
  String get excluirContaTitulo;

  /// No description provided for @excluirContaTexto.
  ///
  /// In pt, this message translates to:
  /// **'Todos os seus registros, refeições e dados do paciente serão apagados permanentemente. Esta ação não pode ser desfeita.'**
  String get excluirContaTexto;

  /// No description provided for @excluir.
  ///
  /// In pt, this message translates to:
  /// **'Excluir'**
  String get excluir;

  /// No description provided for @senhaIncorretaNadaApagado.
  ///
  /// In pt, this message translates to:
  /// **'Senha incorreta. Nada foi apagado.'**
  String get senhaIncorretaNadaApagado;

  /// No description provided for @contaDiferente.
  ///
  /// In pt, this message translates to:
  /// **'Entre com a mesma conta usada no app. Nada foi apagado.'**
  String get contaDiferente;

  /// No description provided for @reloginNecessario.
  ///
  /// In pt, this message translates to:
  /// **'Por segurança, saia, entre novamente e repita a exclusão.'**
  String get reloginNecessario;

  /// No description provided for @excluirErro.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível excluir a conta. Tente novamente.'**
  String get excluirErro;

  /// No description provided for @confirmeSenha.
  ///
  /// In pt, this message translates to:
  /// **'Confirme sua senha'**
  String get confirmeSenha;

  /// No description provided for @maisPaciente.
  ///
  /// In pt, this message translates to:
  /// **'Dados do Paciente'**
  String get maisPaciente;

  /// No description provided for @maisRefeicoes.
  ///
  /// In pt, this message translates to:
  /// **'Tipos de Refeição'**
  String get maisRefeicoes;

  /// No description provided for @maisFaixas.
  ///
  /// In pt, this message translates to:
  /// **'Faixas de glicemia e fonte'**
  String get maisFaixas;

  /// No description provided for @maisPrivacidade.
  ///
  /// In pt, this message translates to:
  /// **'Política de Privacidade'**
  String get maisPrivacidade;

  /// No description provided for @maisPrivacidadeAnuncios.
  ///
  /// In pt, this message translates to:
  /// **'Privacidade dos anúncios'**
  String get maisPrivacidadeAnuncios;

  /// No description provided for @maisRemoverAnuncios.
  ///
  /// In pt, this message translates to:
  /// **'Remover anúncios'**
  String get maisRemoverAnuncios;

  /// No description provided for @maisCupom.
  ///
  /// In pt, this message translates to:
  /// **'Resgatar cupom'**
  String get maisCupom;

  /// No description provided for @maisRestaurar.
  ///
  /// In pt, this message translates to:
  /// **'Restaurar compras'**
  String get maisRestaurar;

  /// No description provided for @maisUnidade.
  ///
  /// In pt, this message translates to:
  /// **'Unidade de glicemia'**
  String get maisUnidade;

  /// No description provided for @sair.
  ///
  /// In pt, this message translates to:
  /// **'Sair'**
  String get sair;

  /// No description provided for @excluirConta.
  ///
  /// In pt, this message translates to:
  /// **'Excluir conta'**
  String get excluirConta;

  /// No description provided for @erroEmailNaoCadastrado.
  ///
  /// In pt, this message translates to:
  /// **'E-mail não cadastrado.'**
  String get erroEmailNaoCadastrado;

  /// No description provided for @erroSenhaIncorreta.
  ///
  /// In pt, this message translates to:
  /// **'Senha incorreta.'**
  String get erroSenhaIncorreta;

  /// No description provided for @erroEmailEmUso.
  ///
  /// In pt, this message translates to:
  /// **'E-mail já cadastrado. Faça login.'**
  String get erroEmailEmUso;

  /// No description provided for @erroSenhaFraca.
  ///
  /// In pt, this message translates to:
  /// **'Senha muito fraca (mínimo 6 caracteres).'**
  String get erroSenhaFraca;

  /// No description provided for @erroEmailInvalido.
  ///
  /// In pt, this message translates to:
  /// **'E-mail inválido.'**
  String get erroEmailInvalido;

  /// No description provided for @erroSemInternet.
  ///
  /// In pt, this message translates to:
  /// **'Sem conexão com a internet.'**
  String get erroSemInternet;

  /// No description provided for @erroMuitasTentativas.
  ///
  /// In pt, this message translates to:
  /// **'Muitas tentativas. Tente mais tarde.'**
  String get erroMuitasTentativas;

  /// No description provided for @erroAutenticar.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao autenticar. Tente novamente.'**
  String get erroAutenticar;

  /// No description provided for @erroGoogle.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao entrar com Google.'**
  String get erroGoogle;

  /// No description provided for @erroApple.
  ///
  /// In pt, this message translates to:
  /// **'Erro ao entrar com Apple.'**
  String get erroApple;

  /// No description provided for @digiteEmailRedefinir.
  ///
  /// In pt, this message translates to:
  /// **'Digite seu e-mail antes de redefinir a senha.'**
  String get digiteEmailRedefinir;

  /// No description provided for @emailRedefinicaoEnviado.
  ///
  /// In pt, this message translates to:
  /// **'E-mail de redefinição enviado para {email}.'**
  String emailRedefinicaoEnviado(String email);

  /// No description provided for @erroEnviarEmail.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível enviar o e-mail.'**
  String get erroEnviarEmail;

  /// No description provided for @slogan.
  ///
  /// In pt, this message translates to:
  /// **'Monitore sua glicemia com facilidade'**
  String get slogan;

  /// No description provided for @entrar.
  ///
  /// In pt, this message translates to:
  /// **'Entrar'**
  String get entrar;

  /// No description provided for @criarConta.
  ///
  /// In pt, this message translates to:
  /// **'Criar conta'**
  String get criarConta;

  /// No description provided for @email.
  ///
  /// In pt, this message translates to:
  /// **'E-mail'**
  String get email;

  /// No description provided for @senha.
  ///
  /// In pt, this message translates to:
  /// **'Senha'**
  String get senha;

  /// No description provided for @informeEmail.
  ///
  /// In pt, this message translates to:
  /// **'Informe o e-mail'**
  String get informeEmail;

  /// No description provided for @emailInvalido.
  ///
  /// In pt, this message translates to:
  /// **'E-mail inválido'**
  String get emailInvalido;

  /// No description provided for @informeSenha.
  ///
  /// In pt, this message translates to:
  /// **'Informe a senha'**
  String get informeSenha;

  /// No description provided for @minimo6.
  ///
  /// In pt, this message translates to:
  /// **'Mínimo 6 caracteres'**
  String get minimo6;

  /// No description provided for @esqueciSenha.
  ///
  /// In pt, this message translates to:
  /// **'Esqueci minha senha'**
  String get esqueciSenha;

  /// No description provided for @ou.
  ///
  /// In pt, this message translates to:
  /// **'ou'**
  String get ou;

  /// No description provided for @continuarGoogle.
  ///
  /// In pt, this message translates to:
  /// **'Continuar com Google'**
  String get continuarGoogle;

  /// No description provided for @continuarApple.
  ///
  /// In pt, this message translates to:
  /// **'Continuar com Apple'**
  String get continuarApple;

  /// No description provided for @dadosSalvos.
  ///
  /// In pt, this message translates to:
  /// **'Dados salvos!'**
  String get dadosSalvos;

  /// No description provided for @idadeAnos.
  ///
  /// In pt, this message translates to:
  /// **'{n, plural, =1{1 ano} other{{n} anos}}'**
  String idadeAnos(int n);

  /// No description provided for @nomeCompleto.
  ///
  /// In pt, this message translates to:
  /// **'Nome completo'**
  String get nomeCompleto;

  /// No description provided for @informeNome.
  ///
  /// In pt, this message translates to:
  /// **'Informe o nome'**
  String get informeNome;

  /// No description provided for @pesoKg.
  ///
  /// In pt, this message translates to:
  /// **'Peso (kg)'**
  String get pesoKg;

  /// No description provided for @pesoInvalido.
  ///
  /// In pt, this message translates to:
  /// **'Peso inválido'**
  String get pesoInvalido;

  /// No description provided for @idadeValor.
  ///
  /// In pt, this message translates to:
  /// **'Idade: {idade}'**
  String idadeValor(String idade);

  /// No description provided for @erroCamera.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível usar a câmera ou a galeria.'**
  String get erroCamera;

  /// No description provided for @escolherGaleria.
  ///
  /// In pt, this message translates to:
  /// **'Escolher da galeria'**
  String get escolherGaleria;

  /// No description provided for @tirarFoto.
  ///
  /// In pt, this message translates to:
  /// **'Tirar foto'**
  String get tirarFoto;

  /// No description provided for @removerFoto.
  ///
  /// In pt, this message translates to:
  /// **'Remover foto'**
  String get removerFoto;

  /// No description provided for @alterarFoto.
  ///
  /// In pt, this message translates to:
  /// **'Alterar foto do paciente'**
  String get alterarFoto;

  /// No description provided for @dataNascimento.
  ///
  /// In pt, this message translates to:
  /// **'Data de nascimento'**
  String get dataNascimento;

  /// No description provided for @removerRefeicao.
  ///
  /// In pt, this message translates to:
  /// **'Remover refeição?'**
  String get removerRefeicao;

  /// No description provided for @horarioDe.
  ///
  /// In pt, this message translates to:
  /// **'Horário — {nome}'**
  String horarioDe(String nome);

  /// No description provided for @horarioAtual.
  ///
  /// In pt, this message translates to:
  /// **'Horário atual: {horario}'**
  String horarioAtual(String horario);

  /// No description provided for @horarioLembrete.
  ///
  /// In pt, this message translates to:
  /// **'Horário do lembrete'**
  String get horarioLembrete;

  /// No description provided for @novaRefeicaoHint.
  ///
  /// In pt, this message translates to:
  /// **'Nova refeição...'**
  String get novaRefeicaoHint;

  /// No description provided for @definirHorario.
  ///
  /// In pt, this message translates to:
  /// **'Definir horário'**
  String get definirHorario;

  /// No description provided for @refeicaoJejum.
  ///
  /// In pt, this message translates to:
  /// **'Em jejum'**
  String get refeicaoJejum;

  /// No description provided for @refeicaoPosJejum.
  ///
  /// In pt, this message translates to:
  /// **'2h após jejum'**
  String get refeicaoPosJejum;

  /// No description provided for @refeicaoAlmoco.
  ///
  /// In pt, this message translates to:
  /// **'Almoço'**
  String get refeicaoAlmoco;

  /// No description provided for @refeicaoPosAlmoco.
  ///
  /// In pt, this message translates to:
  /// **'2h após Almoço'**
  String get refeicaoPosAlmoco;

  /// No description provided for @refeicaoCafeTarde.
  ///
  /// In pt, this message translates to:
  /// **'Café da Tarde'**
  String get refeicaoCafeTarde;

  /// No description provided for @refeicaoJantar.
  ///
  /// In pt, this message translates to:
  /// **'Jantar'**
  String get refeicaoJantar;

  /// No description provided for @erroPdf.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível gerar o PDF.'**
  String get erroPdf;

  /// No description provided for @exportarPdf.
  ///
  /// In pt, this message translates to:
  /// **'Exportar PDF'**
  String get exportarPdf;

  /// No description provided for @de.
  ///
  /// In pt, this message translates to:
  /// **'De'**
  String get de;

  /// No description provided for @ate.
  ///
  /// In pt, this message translates to:
  /// **'Até'**
  String get ate;

  /// No description provided for @erroDados.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível carregar os dados.'**
  String get erroDados;

  /// No description provided for @nenhumaMedicaoPeriodo.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma medição no período selecionado.'**
  String get nenhumaMedicaoPeriodo;

  /// No description provided for @periodoAnalisado.
  ///
  /// In pt, this message translates to:
  /// **'Período analisado'**
  String get periodoAnalisado;

  /// No description provided for @inicio.
  ///
  /// In pt, this message translates to:
  /// **'Início'**
  String get inicio;

  /// No description provided for @fim.
  ///
  /// In pt, this message translates to:
  /// **'Fim'**
  String get fim;

  /// No description provided for @total.
  ///
  /// In pt, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @medicoes.
  ///
  /// In pt, this message translates to:
  /// **'{n, plural, =1{1 medição} other{{n} medições}}'**
  String medicoes(int n);

  /// No description provided for @resumoGeral.
  ///
  /// In pt, this message translates to:
  /// **'Resumo geral'**
  String get resumoGeral;

  /// No description provided for @media.
  ///
  /// In pt, this message translates to:
  /// **'Média'**
  String get media;

  /// No description provided for @menor.
  ///
  /// In pt, this message translates to:
  /// **'Menor'**
  String get menor;

  /// No description provided for @maior.
  ///
  /// In pt, this message translates to:
  /// **'Maior'**
  String get maior;

  /// No description provided for @distribuicaoNivel.
  ///
  /// In pt, this message translates to:
  /// **'Distribuição por nível'**
  String get distribuicaoNivel;

  /// No description provided for @evolucao.
  ///
  /// In pt, this message translates to:
  /// **'Evolução das medições'**
  String get evolucao;

  /// No description provided for @mediaPorRefeicao.
  ///
  /// In pt, this message translates to:
  /// **'Média por refeição'**
  String get mediaPorRefeicao;

  /// No description provided for @pdfTitulo.
  ///
  /// In pt, this message translates to:
  /// **'Relatório de Glicemia'**
  String get pdfTitulo;

  /// No description provided for @pdfNenhumaMedicao.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma medição no período.'**
  String get pdfNenhumaMedicao;

  /// No description provided for @pdfPeriodo.
  ///
  /// In pt, this message translates to:
  /// **'Período: {periodo}'**
  String pdfPeriodo(String periodo);

  /// No description provided for @pdfGeradoEm.
  ///
  /// In pt, this message translates to:
  /// **'Gerado em: {data}'**
  String pdfGeradoEm(String data);

  /// No description provided for @pdfHistorico.
  ///
  /// In pt, this message translates to:
  /// **'Histórico de Medições'**
  String get pdfHistorico;

  /// No description provided for @pdfPagina.
  ///
  /// In pt, this message translates to:
  /// **'Página {n}'**
  String pdfPagina(int n);

  /// No description provided for @pdfIdade.
  ///
  /// In pt, this message translates to:
  /// **'Idade: {idade}'**
  String pdfIdade(String idade);

  /// No description provided for @pdfPeso.
  ///
  /// In pt, this message translates to:
  /// **'Peso: {peso} kg'**
  String pdfPeso(String peso);

  /// No description provided for @pdfPaciente.
  ///
  /// In pt, this message translates to:
  /// **'Paciente:'**
  String get pdfPaciente;

  /// No description provided for @pdfTotalMedicoes.
  ///
  /// In pt, this message translates to:
  /// **'Total de medições no período: {n}'**
  String pdfTotalMedicoes(int n);

  /// No description provided for @pdfFaixaMuitoAlto.
  ///
  /// In pt, this message translates to:
  /// **'{limite} ou mais'**
  String pdfFaixaMuitoAlto(String limite);

  /// No description provided for @pdfNivel.
  ///
  /// In pt, this message translates to:
  /// **'Nível'**
  String get pdfNivel;

  /// No description provided for @pdfData.
  ///
  /// In pt, this message translates to:
  /// **'Data'**
  String get pdfData;

  /// No description provided for @pdfHora.
  ///
  /// In pt, this message translates to:
  /// **'Hora'**
  String get pdfHora;

  /// No description provided for @pdfValor.
  ///
  /// In pt, this message translates to:
  /// **'Valor'**
  String get pdfValor;

  /// No description provided for @notifTitulo.
  ///
  /// In pt, this message translates to:
  /// **'Hora de medir a glicemia'**
  String get notifTitulo;

  /// No description provided for @notifCorpo.
  ///
  /// In pt, this message translates to:
  /// **'{refeicao} — registre sua medição agora'**
  String notifCorpo(String refeicao);

  /// No description provided for @notifCanal.
  ///
  /// In pt, this message translates to:
  /// **'Lembretes de Glicemia'**
  String get notifCanal;

  /// No description provided for @notifCanalDescricao.
  ///
  /// In pt, this message translates to:
  /// **'Lembretes para medir a glicemia'**
  String get notifCanalDescricao;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
