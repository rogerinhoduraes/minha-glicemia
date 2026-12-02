// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Minha Glicemia';

  @override
  String get cancelar => 'Cancelar';

  @override
  String get salvar => 'Salvar';

  @override
  String get remover => 'Remover';

  @override
  String get alterar => 'Alterar';

  @override
  String get apagar => 'Apagar';

  @override
  String get confirmar => 'Confirmar';

  @override
  String get tentarNovamente => 'Tentar novamente';

  @override
  String erroDetalhe(String erro) {
    return 'Erro: $erro';
  }

  @override
  String get nivelNormal => 'Normal';

  @override
  String get nivelAlto => 'Alto';

  @override
  String get nivelMuitoAlto => 'Muito alto';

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
  String get nenhumaMedicao => 'Nenhuma medição ainda';

  @override
  String valorInvalido(String min, String max, String unidade) {
    return 'Informe um valor válido ($min–$max $unidade)';
  }

  @override
  String get selecioneRefeicao => 'Selecione uma refeição';

  @override
  String get registroSalvo => 'Registro salvo!';

  @override
  String get erroSalvar => 'Não foi possível salvar. Tente novamente.';

  @override
  String get editarRegistro => 'Editar Registro';

  @override
  String get novaMedicao => 'Nova Medição';

  @override
  String get salvarAlteracoes => 'Salvar alterações';

  @override
  String get salvarRegistro => 'Salvar registro';

  @override
  String get refeicao => 'Refeição';

  @override
  String get nenhumaRefeicao => 'Nenhuma refeição cadastrada';

  @override
  String get apagarRegistro => 'Apagar registro?';

  @override
  String get historico => 'Histórico';

  @override
  String get erroHistorico => 'Não foi possível carregar o histórico.';

  @override
  String get faixasEFonte => 'Faixas e fonte';

  @override
  String get faixasTitulo => 'Faixas de glicemia';

  @override
  String get fonte => 'Fonte';

  @override
  String get fonteFaixasTitulo =>
      'Diretriz da Sociedade Brasileira de Diabetes, ed. 2026 — Diagnóstico de diabetes mellitus';

  @override
  String get tabela1 => 'Tabela 1';

  @override
  String get fonteFaixasAviso =>
      'Faixas de referência informativas. Não substituem a avaliação do seu médico, que pode definir metas diferentes para você.';

  @override
  String get tabInicio => 'Início';

  @override
  String get tabRelatorio => 'Relatório';

  @override
  String get tabMais => 'Mais';

  @override
  String get compraIndisponivel =>
      'Compra indisponível no momento. Tente novamente mais tarde.';

  @override
  String get compraErro => 'Não foi possível iniciar a compra.';

  @override
  String get comprasRestauradas => 'Compras restauradas.';

  @override
  String get restaurarErro => 'Não foi possível restaurar as compras.';

  @override
  String get excluirContaTitulo => 'Excluir conta?';

  @override
  String get excluirContaTexto =>
      'Todos os seus registros, refeições e dados do paciente serão apagados permanentemente. Esta ação não pode ser desfeita.';

  @override
  String get excluir => 'Excluir';

  @override
  String get senhaIncorretaNadaApagado => 'Senha incorreta. Nada foi apagado.';

  @override
  String get contaDiferente =>
      'Entre com a mesma conta usada no app. Nada foi apagado.';

  @override
  String get reloginNecessario =>
      'Por segurança, saia, entre novamente e repita a exclusão.';

  @override
  String get excluirErro =>
      'Não foi possível excluir a conta. Tente novamente.';

  @override
  String get confirmeSenha => 'Confirme sua senha';

  @override
  String get maisPaciente => 'Dados do Paciente';

  @override
  String get maisRefeicoes => 'Tipos de Refeição';

  @override
  String get maisFaixas => 'Faixas de glicemia e fonte';

  @override
  String get maisPrivacidade => 'Política de Privacidade';

  @override
  String get maisPrivacidadeAnuncios => 'Privacidade dos anúncios';

  @override
  String get maisRemoverAnuncios => 'Remover anúncios';

  @override
  String get maisCupom => 'Resgatar cupom';

  @override
  String get maisRestaurar => 'Restaurar compras';

  @override
  String get maisUnidade => 'Unidade de glicemia';

  @override
  String get sair => 'Sair';

  @override
  String get excluirConta => 'Excluir conta';

  @override
  String get erroEmailNaoCadastrado => 'E-mail não cadastrado.';

  @override
  String get erroSenhaIncorreta => 'Senha incorreta.';

  @override
  String get erroEmailEmUso => 'E-mail já cadastrado. Faça login.';

  @override
  String get erroSenhaFraca => 'Senha muito fraca (mínimo 6 caracteres).';

  @override
  String get erroEmailInvalido => 'E-mail inválido.';

  @override
  String get erroSemInternet => 'Sem conexão com a internet.';

  @override
  String get erroMuitasTentativas => 'Muitas tentativas. Tente mais tarde.';

  @override
  String get erroAutenticar => 'Erro ao autenticar. Tente novamente.';

  @override
  String get erroGoogle => 'Erro ao entrar com Google.';

  @override
  String get erroApple => 'Erro ao entrar com Apple.';

  @override
  String get digiteEmailRedefinir =>
      'Digite seu e-mail antes de redefinir a senha.';

  @override
  String emailRedefinicaoEnviado(String email) {
    return 'E-mail de redefinição enviado para $email.';
  }

  @override
  String get erroEnviarEmail => 'Não foi possível enviar o e-mail.';

  @override
  String get slogan => 'Monitore sua glicemia com facilidade';

  @override
  String get entrar => 'Entrar';

  @override
  String get criarConta => 'Criar conta';

  @override
  String get email => 'E-mail';

  @override
  String get senha => 'Senha';

  @override
  String get informeEmail => 'Informe o e-mail';

  @override
  String get emailInvalido => 'E-mail inválido';

  @override
  String get informeSenha => 'Informe a senha';

  @override
  String get minimo6 => 'Mínimo 6 caracteres';

  @override
  String get esqueciSenha => 'Esqueci minha senha';

  @override
  String get ou => 'ou';

  @override
  String get continuarGoogle => 'Continuar com Google';

  @override
  String get continuarApple => 'Continuar com Apple';

  @override
  String get dadosSalvos => 'Dados salvos!';

  @override
  String idadeAnos(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n anos',
      one: '1 ano',
    );
    return '$_temp0';
  }

  @override
  String get nomeCompleto => 'Nome completo';

  @override
  String get informeNome => 'Informe o nome';

  @override
  String get pesoKg => 'Peso (kg)';

  @override
  String get pesoInvalido => 'Peso inválido';

  @override
  String idadeValor(String idade) {
    return 'Idade: $idade';
  }

  @override
  String get erroCamera => 'Não foi possível usar a câmera ou a galeria.';

  @override
  String get escolherGaleria => 'Escolher da galeria';

  @override
  String get tirarFoto => 'Tirar foto';

  @override
  String get removerFoto => 'Remover foto';

  @override
  String get alterarFoto => 'Alterar foto do paciente';

  @override
  String get dataNascimento => 'Data de nascimento';

  @override
  String get removerRefeicao => 'Remover refeição?';

  @override
  String horarioDe(String nome) {
    return 'Horário — $nome';
  }

  @override
  String horarioAtual(String horario) {
    return 'Horário atual: $horario';
  }

  @override
  String get horarioLembrete => 'Horário do lembrete';

  @override
  String get novaRefeicaoHint => 'Nova refeição...';

  @override
  String get definirHorario => 'Definir horário';

  @override
  String get refeicaoJejum => 'Em jejum';

  @override
  String get refeicaoPosJejum => '2h após jejum';

  @override
  String get refeicaoAlmoco => 'Almoço';

  @override
  String get refeicaoPosAlmoco => '2h após Almoço';

  @override
  String get refeicaoCafeTarde => 'Café da Tarde';

  @override
  String get refeicaoJantar => 'Jantar';

  @override
  String get erroPdf => 'Não foi possível gerar o PDF.';

  @override
  String get exportarPdf => 'Exportar PDF';

  @override
  String get de => 'De';

  @override
  String get ate => 'Até';

  @override
  String get erroDados => 'Não foi possível carregar os dados.';

  @override
  String get nenhumaMedicaoPeriodo => 'Nenhuma medição no período selecionado.';

  @override
  String get periodoAnalisado => 'Período analisado';

  @override
  String get inicio => 'Início';

  @override
  String get fim => 'Fim';

  @override
  String get total => 'Total';

  @override
  String medicoes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n medições',
      one: '1 medição',
    );
    return '$_temp0';
  }

  @override
  String get resumoGeral => 'Resumo geral';

  @override
  String get media => 'Média';

  @override
  String get menor => 'Menor';

  @override
  String get maior => 'Maior';

  @override
  String get distribuicaoNivel => 'Distribuição por nível';

  @override
  String get evolucao => 'Evolução das medições';

  @override
  String get mediaPorRefeicao => 'Média por refeição';

  @override
  String get pdfTitulo => 'Relatório de Glicemia';

  @override
  String get pdfNenhumaMedicao => 'Nenhuma medição no período.';

  @override
  String pdfPeriodo(String periodo) {
    return 'Período: $periodo';
  }

  @override
  String pdfGeradoEm(String data) {
    return 'Gerado em: $data';
  }

  @override
  String get pdfHistorico => 'Histórico de Medições';

  @override
  String pdfPagina(int n) {
    return 'Página $n';
  }

  @override
  String pdfIdade(String idade) {
    return 'Idade: $idade';
  }

  @override
  String pdfPeso(String peso) {
    return 'Peso: $peso kg';
  }

  @override
  String get pdfPaciente => 'Paciente:';

  @override
  String pdfTotalMedicoes(int n) {
    return 'Total de medições no período: $n';
  }

  @override
  String pdfFaixaMuitoAlto(String limite) {
    return '$limite ou mais';
  }

  @override
  String get pdfNivel => 'Nível';

  @override
  String get pdfData => 'Data';

  @override
  String get pdfHora => 'Hora';

  @override
  String get pdfValor => 'Valor';

  @override
  String get notifTitulo => 'Hora de medir a glicemia';

  @override
  String notifCorpo(String refeicao) {
    return '$refeicao — registre sua medição agora';
  }

  @override
  String get notifCanal => 'Lembretes de Glicemia';

  @override
  String get notifCanalDescricao => 'Lembretes para medir a glicemia';
}
