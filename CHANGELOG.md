# Changelog

Mudanças relevantes do projeto. Formato baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.0.0/).
Versões no formato `nome (build)`, como no `pubspec.yaml`.

---

## [1.1.0 (8)] — 2026-12-02

Enviada para revisão no Google Play e na App Store em 2026-12-02.

### Adicionado
- App em inglês e espanhol, além de português; outros idiomas usam inglês
- Datas e números no formato da região do aparelho
- Unidade mmol/L, além de mg/dL (Mais › Unidade de glicemia), com padrão pela região do aparelho; valores continuam gravados em mg/dL
- Refeições padrão criadas no idioma do aparelho, identificadas por `chave`
- Textos de permissão do iOS em pt-BR, inglês e espanhol
- Fichas das lojas em inglês e espanhol (`docs/store_listing.md`)

### Corrigido
- Exclusão de conta reautentica antes de apagar os dados
- Lembretes usam o fuso horário local do aparelho (antes, fixo em São Paulo)
- PDF: caracteres que a fonte não exibia, numeração de páginas e largura da coluna de hora
- Teclado do registro fecha ao tocar fora do campo (iOS)
- Layout edge-to-edge no Android

---

## [1.0.1 (5–7)] — 2026-10-29 a 2026-11-16

Primeira versão publicada: aprovada na App Store (build 5) e no Google Play (builds 6 e 7, Android aprovado em 2026-11-16). Inclui tudo o que está na 1.0.0 abaixo.

### Adicionado
- Foto do paciente (galeria ou câmera), guardada só no aparelho

### Alterado
- Android publicado com o novo pacote `com.minhaglicemia.app`
- Android usa o app AdMob vinculado ao Play; banner no formato padrão

### Corrigido
- Crash no release do Android

---

## [1.0.0 (1–4)] — 2026-10

Enviada à Apple e rejeitada (diretrizes 1.4.1, 2.1(b) e 2.3.10); não chegou às lojas. As correções (fonte das faixas no app, captura e nota de revisão da compra) seguiram na 1.0.1.

### Adicionado
- Navegação inferior (Início, Relatório, Mais) e redesign das telas
- Login por e-mail/senha, Google e Sign in with Apple; exclusão de conta pelo app
- Consentimento UMP/ATT, banner e intersticial (antes de compartilhar o PDF)
- Compra única para remover anúncios, com restauração e resgate de cupons
- Fonte das faixas de glicemia no app (Diretriz da SBD)
- Refeições padrão protegidas contra exclusão e recriadas se faltarem
- Política de privacidade e página de suporte
- Privacy manifest, entitlements e declaração de criptografia no iOS
- Testes de modelos e do `GlicemiaService` com `fake_cloud_firestore`

### Removido
- Login com Facebook e login anônimo

---

## [0.x] — 2026-05 (desenvolvimento)

- Registro de medições com refeição e classificação por faixa
- Histórico em tempo real com edição e exclusão
- Perfil do paciente, refeições personalizáveis com horário e lembretes
- Relatório por período com exportação em PDF
- Tema Material 3 com Nunito Sans, ícone e splash
