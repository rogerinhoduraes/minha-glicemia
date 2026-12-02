# Minha Glicemia

Diário pessoal de glicemia em Flutter, para Android e iOS. O usuário registra medições, associa cada uma a uma refeição, acompanha o histórico e gera um relatório em PDF para o médico. Os dados ficam no Firebase, separados por conta.

- Google Play: `com.minhaglicemia.app`
- App Store: app id 6823675779 (bundle `com.minhaglicemia.minhaGlicemia`)
- Versão atual: **1.1.0 (8)** — ver [CHANGELOG.md](CHANGELOG.md)

---

## Funcionalidades

- Registro de medições com data, hora e refeição
- Unidade **mg/dL ou mmol/L** (Mais › Unidade de glicemia); o padrão segue a região do aparelho
- Faixas de glicemia: **Normal** (< 140 mg/dL), **Alto** (140–199), **Muito alto** (≥ 200), com a fonte das faixas no app (Diretriz da SBD)
- Histórico em tempo real com edição e exclusão
- Relatório por período (padrão: últimos 30 dias): gráfico, média, menor/maior valor, distribuição por faixa e média por refeição
- PDF do relatório para compartilhar
- Refeições personalizáveis (adicionar, reordenar, horário); seis refeições padrão
- Lembretes diários por refeição, no fuso horário local do aparelho
- Perfil do paciente (nome, peso, data de nascimento) e foto guardada só no aparelho
- Login por e-mail/senha, Google ou Apple; recuperação de senha; exclusão de conta pelo app
- Interface em **português, inglês e espanhol** (outros idiomas caem para inglês)
- Anúncios AdMob (banner e intersticial) com consentimento UMP/ATT, e compra única para removê-los (com resgate de cupom e restauração)

---

## Stack

| Camada | Tecnologia |
|---|---|
| UI | Flutter 3 · Material 3 · Google Fonts (Nunito Sans) |
| Idiomas | `flutter_localizations` · gen-l10n (ARB) · `intl` |
| Autenticação | Firebase Auth · Google Sign-In · Sign in with Apple |
| Dados | Cloud Firestore · `shared_preferences` (preferências locais) |
| Métricas | Firebase Analytics |
| Anúncios e compras | Google Mobile Ads (AdMob + UMP) · App Tracking Transparency · `in_app_purchase` |
| PDF | `pdf` · `printing` |
| Notificações | `flutter_local_notifications` · `timezone` · `flutter_timezone` |
| Foto | `image_picker` · `path_provider` |
| Build | flutter_launcher_icons · flutter_native_splash |

---

## Estrutura

```
lib/
├── main.dart                  # Firebase, serviços, tema, idiomas e roteamento por login
├── firebase_options.dart      # Gerado pelo FlutterFire CLI (não editar)
├── l10n/                      # app_{pt,en,es}.arb + código gerado + L10n (resolução e formato regional)
├── models/                    # Paciente, RegistroGlicemia (+ NivelGlicemia), TipoRefeicao
├── services/
│   ├── auth_service.dart          # E-mail, Google, Apple, reset de senha, exclusão de conta
│   ├── glicemia_service.dart      # Único acesso ao Firestore (registros, perfil, refeições)
│   ├── unidade_service.dart       # mg/dL ↔ mmol/L (gravação sempre em mg/dL)
│   ├── notificacao_service.dart   # Lembretes diários no fuso local
│   ├── pdf_service.dart           # PDF do relatório
│   ├── ads_service.dart           # UMP → ATT → AdMob, intersticial
│   ├── compra_service.dart        # Compra única "remover_anuncios"
│   ├── foto_perfil_service.dart   # Foto do paciente no armazenamento local
│   └── analytics_service.dart     # Eventos do Firebase Analytics
├── screens/                   # login, main (abas + menu Mais), home, relatorio, paciente, refeicao
└── widgets/                   # form_registro, lista_historico, ad_banner, fonte_faixas
test/                          # modelos, GlicemiaService (fake Firestore), unidade, l10n, foto
docs/                          # arquitetura, textos das lojas, páginas de suporte/privacidade, capturas
scripts/ci-local.sh            # CI local (analyze + testes), chamado pelo hook pre-push
```

Detalhes de dados e fluxos em [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md). Textos das lojas em [docs/store_listing.md](docs/store_listing.md).

---

## Ambiente

Pré-requisitos: Flutter 3 (Dart ≥ 3.11.5), Xcode com conta do time Apple (para iOS), CocoaPods, projeto Firebase.

```bash
flutter pub get
git config core.hooksPath .githooks   # ativa o CI local no push
```

Arquivos locais, fora do Git:

| Arquivo | Origem |
|---|---|
| `android/app/google-services.json`, `ios/Runner/GoogleService-Info.plist` | `flutterfire configure` / Console do Firebase |
| `android/key.properties` + keystore | Chave de upload do Play (ver CLAUDE.md) |

Regras do Firestore: `firebase deploy --only firestore:rules`.

---

## Comandos

```bash
flutter run                                  # debug
flutter run --dart-define=ADS_EEA=true       # simula consentimento GDPR
flutter run --dart-define=SEM_ANUNCIOS=true  # sem anúncios (capturas de tela)
flutter analyze && flutter test              # ou scripts/ci-local.sh
flutter gen-l10n                             # após editar lib/l10n/*.arb
flutter build appbundle --release            # AAB para o Play
flutter build ipa --release                  # archive + IPA para a App Store
```

---

## Publicação

- **Android:** `flutter build appbundle --release` gera `build/app/outputs/bundle/release/app-release.aab`. O upload é manual no Play Console (Produção › Criar nova versão).
- **iOS:** com a conta Apple no Xcode, o archive é enviado por `xcodebuild -exportArchive` com `method=app-store-connect` e `destination=upload` (ou pelo Organizer). Depois, selecionar o build na versão do App Store Connect e enviar para revisão.
- Antes de publicar: subir `version` no `pubspec.yaml`, rodar o CI local e atualizar o CHANGELOG e `docs/store_listing.md`.

---

## Pendências conhecidas

| Item | Situação |
|---|---|
| Capturas de tela das lojas | Só em português |
| Páginas de suporte e privacidade (github.io) | Só em português |
| Declaração de status de comerciante (Play) | Até 01/02/2027 |
| Novas perguntas de classificação etária (Apple) | Até 15/01/2027 |
