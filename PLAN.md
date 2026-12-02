# Minha Glicemia — plano

## Registrar medições {#registro}
tech: HomeScreen + FormRegistro + ListaHistorico + GlicemiaService
files: [lib/screens/home_screen.dart, lib/widgets/form_registro.dart, lib/widgets/lista_historico.dart, lib/services/glicemia_service.dart, lib/services/unidade_service.dart, lib/models/**, test/**]
- [x] Testes dos models e do GlicemiaService {#testes}
  by: claude
- [x] Corrigir erro do seletor de refeição e histórico espremido em telas baixas {#layout-home}
  by: claude
- [x] Mostrar a fonte (SBD) das faixas Normal/Alto/Muito alto no app e no PDF {#fonte-faixas}
  by: claude
  tech: rejeição Apple 1.4.1; widget FonteFaixas no histórico, relatório e Mais; rodapé no PDF; limites < 140 / 140–199 / ≥ 200
links: [anuncios]

## Gerar relatório em PDF {#relatorio}
tech: RelatorioScreen + PdfService
files: [lib/screens/relatorio_screen.dart, lib/services/pdf_service.dart]
needs: [registro]
links: [anuncios]

## Cadastrar paciente e refeições {#cadastros}
tech: PacienteScreen, RefeicaoScreen, lembretes via NotificacaoService
files: [lib/screens/paciente_screen.dart, lib/screens/refeicao_screen.dart, lib/services/notificacao_service.dart]
- [x] Trocar onReorder obsoleto por onReorderItem {#onreorder}
  by: claude
- [x] Impedir exclusão das refeições padrão {#refeicoes-padrao}
  by: claude
- [x] Alinhar sino e ícone de ordem na lista de refeições {#icones-refeicao}
  by: claude
- [x] Trocar a foto do paciente (galeria ou câmera), guardada só no aparelho {#foto-perfil}
  by: claude
  tech: image_picker + path_provider, arquivo perfil_<uid>.jpg em documentos; sem Firestore/Storage; apagada na exclusão da conta
- [x] Lembretes tocam na hora local do aparelho, em qualquer país {#lembrete-fuso}
  by: claude
  from: agent
  tech: flutter_timezone no lugar de America/Sao_Paulo fixo (fallback mantém São Paulo)

## Entrar e gerenciar a conta {#conta}
tech: AuthService (e-mail, Google, Apple), exclusão de conta
files: [lib/screens/login_screen.dart, lib/screens/main_screen.dart, lib/services/auth_service.dart, firestore.rules]
- [x] Atualizar login Google para google_sign_in 7 {#google-sign-in-7}
  by: claude
- [ ] Configurar login Google no iOS (CLIENT_ID + URL scheme) {#google-ios}
  from: agent
- [x] Na exclusão de conta, só apagar os dados depois de garantir que a conta também será apagada {#exclusao-reauth}
  by: claude
  from: agent
  tech: AuthService.deleteAccount reautentica só usuários Apple; para Google/e-mail, apagarDados() roda antes de user.delete() e um requires-recent-login deixava a conta viva sem dados (achado em 2026-12-02). Corrigido: reautentica Google (novo login) e e-mail (diálogo de senha) antes de apagar; testado no emulador Android 17 com conta descartável (senha errada não apaga nada; senha certa exclui e o login passa a falhar)

## Mostrar anúncios {#anuncios}
tech: google_mobile_ads — UMP (consentimento), ATT, banner, intersticial
files: [lib/services/ads_service.dart, lib/widgets/ad_banner.dart, lib/main.dart]
- [~] Pedir consentimento (UMP) antes de carregar anúncios {#consentimento}
  by: claude
- [~] Mostrar intersticial ao exportar PDF {#intersticial}
  by: claude
- [~] Banner único na tela principal (Início + Relatório) {#banner-telas}
  by: claude
- [x] app-ads.txt publicado em rogerinhoduraes.github.io {#app-ads}
- [x] Atualizar Firebase (core 4 / Firestore 6) e AdMob 9 {#deps}
  by: claude
- [~] Vender a remoção de anúncios (compra única) e aceitar cupons das lojas {#remover-anuncios}
  by: claude
  tech: in_app_purchase, produto `remover_anuncios`, códigos de oferta (Apple) e promocionais (Google)

## Publicar nas lojas {#lojas}
tech: assinatura Android, entitlements/ATT/SKAdNetwork iOS, assets de loja
files: [android/**, ios/**, docs/**, pubspec.yaml, l10n.yaml, lib/l10n/**]
- [x] Restaurar CODE_SIGN_ENTITLEMENTS antes de enviar à App Store {#entitlements}
  by: claude
- [x] Atualizar Gradle 9.3.1, AGP 9.1.0 e Kotlin 2.4.0 {#gradle}
  by: claude
- [x] Assinar iOS com o time S75AESUE2H e ativar o provedor Apple no Firebase {#ios-time}
  by: claude
- [x] Criar o app no App Store Connect e enviar o build 1.0.0 (1) {#asc-build1}
  by: claude
- [~] Preencher a ficha da App Store (capturas iPhone e iPad, textos, privacidade, conta demo) {#asc-ficha}
  by: claude
  tech: feito textos, categoria, idade, preço, privacidade, capturas iPhone 6,3" (docs/store_assets/ios/iphone_6_3) e iPad 13", build 1.0.0 (2) enviado; faltam selecionar o build, captura da compra no IAP e enviar para revisão
- [x] Corrigir a rejeição da Apple (1.4.1, 2.1(b), 2.3.10) e reenviar o build 1.0.0 (3) {#asc-rejeicao-1}
  by: claude
  tech: feito: Android fora da descrição, captura e nota de revisão no IAP remover_anuncios, builds 3 e 4 enviados; falta selecionar o build 4, incluir o IAP no envio e reenviar. 2026-12-02: superada — as correções seguiram na 1.0.1, aprovada
- [x] Enviar a versão 1.0.1 (foto do paciente + URL de marketing) para revisão da Apple {#asc-1-0-1}
  by: claude
  tech: build 1.0.1 (5) enviado para revisão em 2026-10-29 (Aguardando revisão, até 48 h), lançamento automático após aprovação. Aprovada: App Store Connect mostra 1.0.1 "Pronto para distribuição" (conferido em 2026-12-02)
- [x] Depois da aprovação da 1.0.1: conferir o sellerUrl e liberar a veiculação de anúncios no AdMob {#admob-verificar}
  by: claude
  from: agent
  tech: 1) curl "https://itunes.apple.com/lookup?id=6823675779&country=br" e ver se sellerUrl = https://rogerinhoduraes.github.io; 2) AdMob > Apps > Minha Glicemia iOS > "Verificar se há atualizações" (o rastreamento do app-ads.txt pode levar dias); 3) status deve passar de "Requer revisão" para "Pronta"
- [x] Vincular o app Android à loja no AdMob depois de publicar no Google Play {#admob-android}
  by: claude
  from: agent
  tech: 2026-11-16: já existia o app ~3491152786 vinculado ao Play (o antigo ~8654114705 não aceita o pacote); migrado o código para ele (manifest, banner 7426528361, intersticial 3790535685), versão 1.0.1+7 enviada para análise do Google em 2026-11-16 (a 1.0.1+6 segue publicada desde 13/11); quando aprovada, conferir no AdMob se o app passa a "Pronta" e concluir esta tarefa. 2026-12-02: AdMob mostra ~3491152786 "Pronta / Veiculação ativada" e app-ads.txt verificado (Play e App Store). Antes: "Veiculação limitada"; depende da publicação no Google Play (app com.minhaglicemia.app, id 4974213702572799963); no AdMob, Apps > Minha Glicemia Android > vincular à loja, usar o novo pacote
- [ ] Depois que o Google liberar o app Android (revisão enviada em 2026-11-10, só Brasil): checar produção, produto e login {#android-pos-aprovacao}
  from: agent
  tech: 1) confirmar a aprovação da 1.0.1+7 (enviada em 2026-11-16) em Visão geral da publicação; 2) instalar da loja e testar login Google (SHA do Play App Signing já está no Firebase) e Apple não se aplica; 3) testar a compra remover_anuncios (produto ATIVO, BRL 4,90, 174 países, só distribuído no Brasil; testar com conta em Configurações > Testes de licença); 4) vincular no AdMob ({#admob-android}); 5) se rejeitado, ler Atividades de envio; 6) (feito: PRs #3 e #4 mergeados). 2026-12-02: item 1 feito — Produção mostrava "Ativo, última versão 7 (1.0.1)"; itens 2 e 3 seguem abertos. Compra remover_anuncios já testada pelo dono na Apple (iOS); falta só no Android
- [x] Testar o app de ponta a ponta no Android 15+ e chamar enableEdgeToEdge() na MainActivity {#android-edge-to-edge}
  by: claude
  from: agent
  tech: ação recomendada pelo Play Console na versão 7 (1.0.1); targetSdk 36 força edge-to-edge; MainActivity hoje é FlutterActivity pura. 2026-12-02: o Flutter já usa SystemUiMode.edgeToEdge por padrão (sem opt-out no SDK 36) e enableEdgeToEdge() é de ComponentActivity, então não foi adicionado; testado no emulador Android 17 (login, Início, Relatório com banner, menu Mais, diálogos): nada sob as barras do sistema
- [x] Mostrar glicemia em mmol/L para quem preferir {#unidade-mmol}
  by: claude
  from: agent
  tech: armazenamento segue em mg/dL inteiro; conversão na entrada, na exibição e no PDF (1 casa decimal, ÷18); padrão mg/dL, mmol/L por padrão só em regiões que usam essa unidade
- [x] Traduzir o app para inglês e espanhol, com datas e números no formato de cada país {#i18n-en-es}
  by: claude
  from: agent
  tech: gen-l10n (lib/l10n/app_{pt,en,es}.arb), idioma do aparelho com fallback para inglês; refeições padrão ganharam chave estável para não duplicar ao trocar de idioma; datas e números pelo país do aparelho quando o idioma coincide (en_GB → 02/12/2026); textos de permissão do iOS em pt-BR.lproj/en.lproj/es.lproj. Testado no simulador iOS em inglês (login, Início, mmol/L, Relatório, exclusão de conta) e PDF em pt/en/es; Android e espanhol não rodaram em aparelho (emulador sem espaço)
- [x] Preparar a versão 1.1.0 e as páginas da loja em inglês e espanhol {#fichas-en-es}
  by: claude
  from: agent
  tech: pubspec 1.1.0+8; textos em docs/store_listing.md. 2026-12-02: PRs #5 e #6 mergeados; release Android testado no emulador (pt/es/fr). Play: AAB 1.1.0 (8) a 100% + fichas en-US/en-GB/es-419/es-ES e pt-BR atualizada em revisão do Google (declaração de IA: não rotular). App Store: versão 1.1.0 com textos pt-BR, en-US, en-GB, es-MX, es-ES; build 8 enviado via xcodebuild (conta no Xcode do dono); em Aguardando revisão, lançamento automático após aprovação
- [ ] Declarar o status de comerciante no Play Console até 01/02/2027 {#play-comerciante}
  from: agent
  tech: aviso da conta Novo Consultoria (4810291150440712710); declaração legal, quem preenche é o dono da conta
- [!] Transferir o app Android da conta pessoal para a Novo Consultoria (4810291150440712710) {#play-transfer}
  from: agent
  tech: substituído em 2026-11-09 pelo novo pacote com.minhaglicemia.app ({#android-novo-pacote}); transferência não é mais necessária
  tech: solicitação ainda não enviada; dono da conta precisa preencher o formulário de transferência (código de verificação ou ID da transação)
- [x] Publicar o Android na Novo Consultoria com o novo pacote com.minhaglicemia.app (produção) {#android-novo-pacote}
  by: claude
  from: agent
  tech: aprovado pelo Google em 2026-11-16 (versão 1.0.1+6, Brasil). applicationId novo, app Android novo no Firebase com SHA-1/SHA-256, google-services.json e firebase_options (bloco android) atualizados, AAB 1.0.1+5. Feito em 2026-11-10: app criado na Novo Consultoria (id 4974213702572799963), AAB em rascunho de produção, declarações (privacidade, anúncios, ID de publicidade, saúde, financeiro, governo), segurança dos dados em rascunho, ficha pt-BR com textos, ícone, gráfico (docs/store_assets/feature_graphic_1024x500.png) e 4 capturas. Falta: detalhes do login (conta teste), classificação IARC, público-alvo, enviar segurança dos dados, tablet se exigido, enviar para revisão; SHA do Play App Signing no Firebase e produto remover_anuncios já feitos em 2026-11-10

## decisions
- 2026-12-02: App Store sem a China continental (174 países); estava disponível por engano. Perguntas novas de classificação etária (localização, encontros) e declarações da China (avaliação de segurança, conteúdo de IA) respondidas com "Não" no App Store Connect.
- 2026-12-02: lançamento global em 3 etapas: (1) correções de exclusão de conta e edge-to-edge, (2) unidade mmol/L opcional (armazenamento segue em mg/dL inteiro, padrão mg/dL), (3) tradução pt/en/es com gen-l10n; China fica fora (Firebase/AdMob/login Google bloqueados). Países e fichas nas lojas só com aprovação a cada passo.
- 2026-11-16: Android passa a usar o app AdMob ~3491152786 (já vinculado ao Play) em vez do ~8654114705, que não pode receber o pacote novo; exige novo build (1.0.1+7).
- 2026-10-16: intersticial só ao exportar PDF (antes do compartilhamento, cooldown de 3 min) — não após salvar medição, que é a ação central e frequente.
- 2026-10-16: banner único no MainScreen (cobre Início e Relatório); IndexedStack manteria dois banners montados, um invisível.
- 2026-10-16: remoção de anúncios é compra única (não assinatura), vinculada à conta da loja (Apple ID / conta Google) e restaurada pela loja — sem validação em servidor.
- 2026-10-16: cupons de isenção usam os códigos das lojas (oferta na Apple, promocionais no Google); cupom próprio no app violaria a diretriz 3.1.1 da Apple.
- 2026-10-19: faixas de glicemia seguem a tabela da Diretriz SBD ed. 2026 (Diagnóstico de DM, TTGO 2 h): Normal < 140, Alto 140–199, Muito alto ≥ 200 — 140 passa de Normal para Alto. Sem separar jejum/pós-refeição e sem rótulos diagnósticos (pré-diabetes/diabetes); fonte citada com link e aviso de que não substitui avaliação médica (exigência Apple 1.4.1).
- 2026-10-29: foto do paciente fica só no aparelho (arquivo local por uid), sem Firebase Storage — evita mudar política de privacidade e rótulo de privacidade da App Store; não sincroniza entre aparelhos.
- 2026-10-29: URL de marketing (https://rogerinhoduraes.github.io) vai na versão 1.0.1, pois a 1.0 está bloqueada; é por ela que o AdMob acha o app-ads.txt.
- 2026-11-09: Android usa novo pacote com.minhaglicemia.app e é publicado direto na conta Novo Consultoria (4810291150440712710), em vez de transferir o pacote com.minhaglicemia.minha_glicemia da conta pessoal; só applicationId muda (namespace e MainActivity ficam). iOS não é afetado.
- 2026-12-02: tradução (pt/en/es) e unidade mmol/L entram como tarefas nos componentes existentes (#lojas e #registro), sem componente novo; valores continuam gravados em mg/dL inteiro e o PDF troca caracteres sem glifo na fonte Helvetica (–, —, •, ≥) por equivalentes Latin-1.
