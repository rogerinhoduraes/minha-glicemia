# Arquitetura — Minha Glicemia

## Camadas

```
┌─────────────────────────────────────────┐
│           Screens / Widgets             │  UI · Flutter Widgets
├─────────────────────────────────────────┤
│               Services                  │  Efeitos colaterais e acesso a dados
├─────────────────────────────────────────┤
│                Models                   │  Classes de dados (fromDoc/toMap)
├─────────────────────────────────────────┤
│ Firebase Auth · Firestore · Analytics   │  Infraestrutura externa
│ AdMob · lojas (IAP) · notificações      │
└─────────────────────────────────────────┘
```

Sem gerenciador de estado externo: `StreamBuilder` + `setState`, e `ValueNotifier` estáticos para estado global pequeno (unidade, compra). As telas chamam os serviços diretamente.

---

## Inicialização e login

```
main()
  ├─ Firebase.initializeApp()
  ├─ UnidadeService.init()        ← unidade salva ou padrão da região
  ├─ NotificacaoService.init()    ← fuso local do aparelho
  ├─ CompraService.init()         ← estado "sem anúncios" + escuta da loja
  └─ runApp(App)
        └─ StreamBuilder(authStateChanges)
              ├─ user != null → MainScreen
              │     ├─ garantirRefeicoesIniciais(nomes no idioma do aparelho)
              │     └─ AdsService.init() após o primeiro frame (UMP → ATT → AdMob)
              └─ user == null → LoginScreen (e-mail/senha, Google, Apple)
```

Não há login anônimo: o usuário entra antes de chegar à `MainScreen`.

`MainScreen` tem as abas **Início** (`HomeScreen`) e **Relatório** (`RelatorioScreen`) num `IndexedStack`, e a aba **Mais**, que abre um menu com paciente, refeições, fonte das faixas, unidade, privacidade, anúncios/compra, sair e excluir conta. O banner fica fora das abas, acima da `NavigationBar`.

---

## Modelos

### `RegistroGlicemia`
| Campo | Tipo | Descrição |
|---|---|---|
| `id` | `String?` | ID do documento (null antes de salvar) |
| `dataHora` | `DateTime` | Momento da medição |
| `refeicao` | `String` | Nome da refeição |
| `valor` | `int` | Glicemia **sempre em mg/dL** |
| `nivel` | `NivelGlicemia` | Calculado: normal < 140 · alto 140–199 · muito alto ≥ 200 |

### `Paciente`
| Campo | Tipo | Descrição |
|---|---|---|
| `nome` | `String` | Nome |
| `dataNascimento` | `DateTime?` | Opcional |
| `peso` | `double?` | kg, opcional |
| `idade` | `int?` | Calculada a partir de `dataNascimento` |

### `TipoRefeicao`
| Campo | Tipo | Descrição |
|---|---|---|
| `id` | `String?` | ID do documento |
| `nome` | `String` | Ex.: "Em jejum", "Almoço" |
| `ordem` | `int` | Posição na lista |
| `horario` | `String?` | "HH:mm" do lembrete |
| `lembreteAtivo` | `bool` | Lembrete diário ligado |
| `chave` | `String?` | Identifica refeição padrão independente do idioma (`jejum`, `pos_jejum`, `almoco`, `pos_almoco`, `cafe_tarde`, `jantar`); null nas criadas pelo usuário |

---

## Firestore

```
usuarios/{uid}/
  perfil/paciente        ← nome, dataNascimento, peso
  registros/{id}         ← dataHora, refeicao, valor (mg/dL)
  refeicoes/{id}         ← nome, chave?, ordem, horario, lembreteAtivo
```

`firestore.rules` permite a cada usuário ler e escrever apenas `usuarios/{uid}/**` (`request.auth.uid == uid`).

A foto do paciente **não** vai para o Firestore: fica em `perfil_{uid}.jpg` na pasta de documentos do app (`FotoPerfilService`).

---

## Serviços

### `AuthService`
E-mail/senha (login, cadastro, reset), Google e Apple. `deleteAccount` reautentica pelo provedor do login **antes** de apagar qualquer dado, chama `GlicemiaService.deletarTodosDados`, revoga o token da Apple quando for o caso e exclui o usuário.

### `GlicemiaService`
Único acesso ao Firestore, sempre escopado ao `uid` atual.

| Método | Descrição |
|---|---|
| `ultimosRegistros({limite})` | Stream dos registros mais recentes (10 por padrão) |
| `buscarRegistrosPorPeriodo` / `buscarTodosRegistros` | Consultas do relatório |
| `salvar` / `editar` / `deletar` | CRUD de registros |
| `buscarPaciente` / `salvarPaciente` | Perfil (`merge: true`) |
| `streamRefeicoes` / `adicionarRefeicao` / `atualizarRefeicao` / `deletarRefeicao` | Refeições |
| `reordenarRefeicoes` | Batch update de `ordem` |
| `garantirRefeicoesIniciais({nomes})` | Cria as refeições padrão que faltarem, no idioma do aparelho |
| `ehPadrao` | Refeições padrão não podem ser removidas (por `chave` ou nome em português, nas antigas) |
| `deletarTodosDados` | Apaga registros, refeições e perfil em lotes |

### `UnidadeService`
Exibição em mg/dL ou mmol/L (fator 18). A gravação é sempre em mg/dL inteiro; a conversão acontece só na entrada e na exibição. Sem escolha salva, usa mmol/L nas regiões onde ela é usual (Reino Unido, Canadá, Austrália, nórdicos etc.). `UnidadeScope` (InheritedNotifier) redesenha os widgets que chamam `UnidadeService.observar`.

### `NotificacaoService`
Lembrete diário por refeição em `zonedSchedule`, no fuso obtido por `flutter_timezone` (fallback `America/Sao_Paulo`). Textos via `L10n.atual`.

### `PdfService`
Relatório em PDF (resumo, distribuição, média por refeição e histórico), no idioma e na unidade atuais. Usa Helvetica do pacote `pdf`, que só cobre Latin-1: evitar caracteres como –, —, • e ≥ nos textos do PDF.

### `AdsService` e `CompraService`
- `AdsService`: consentimento UMP → ATT (iOS) → `MobileAds.initialize()`; intersticial só antes de compartilhar o PDF, com intervalo de 3 minutos. IDs de teste em debug e de produção em release.
- `CompraService`: compra única não consumível `remover_anuncios` (mesmo ID nas duas lojas), restauração e resgate de cupom. O estado fica em `shared_preferences`.

### `AnalyticsService`
Wrapper do Firebase Analytics; o `NavigatorObserver` é registrado em `main.dart`.

---

## Idiomas

- gen-l10n com `lib/l10n/app_{pt,en,es}.arb` (template: `app_pt.arb`). Após editar os ARB, rodar `flutter gen-l10n`; o código gerado é versionado.
- `L10n.resolver` escolhe pt, en ou es pelo idioma do aparelho e usa inglês para os demais.
- `L10n.formato` define `Intl.defaultLocale` pela região do aparelho (ex.: en_GB mostra 02/12/2026), para datas e números.
- `L10n.atual` dá os textos onde não há `BuildContext` (PDF, notificações).
- iOS: `CFBundleLocalizations` e `InfoPlist.strings` em `pt-BR.lproj`, `en.lproj` e `es.lproj` (textos de permissão).

---

## Decisões de design

| Decisão | Motivo |
|---|---|
| `StreamBuilder` em vez de gerenciador de estado | Escopo pequeno; evita dependência extra |
| Valor sempre em mg/dL no Firestore | Uma única fonte; trocar a unidade não reescreve dados |
| `chave` nas refeições padrão | Reconhece a refeição em qualquer idioma e evita duplicar ao trocar o idioma |
| Reautenticar antes de apagar dados | A conta nunca fica viva e vazia se a reautenticação falhar |
| Foto só no aparelho | Não envia imagem de saúde para a nuvem |
| Um único banner fora do `IndexedStack` | Abas ocultas não carregam anúncios |
| Batch write na reordenação | Atualização atômica da ordem |
