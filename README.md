# ALL IN

Plataforma digital para igrejas, criada inicialmente para o Ministério All In e preparada para evoluir para um SaaS multi-tenant.

## Visão geral

Esta primeira versão é um protótipo Flutter executável, navegável e integrado ao Keycloak para autenticação. O app centraliza avisos, eventos, cantina, ofertas, pedidos de oração, escalas, repertório, equipes, visitantes, notificações, perfil e uma visão pastoral resumida.

## Funcionalidades

- Splash screen com identidade ALL IN.
- Onboarding em três etapas.
- Login real via Keycloak.
- Home personalizada para membro, músico e pastor.
- Avisos com filtros e tela de detalhes.
- Eventos com tabs, detalhes e confirmação local.
- Cantina com produtos, carrinho, revisão e pedido confirmado.
- Ofertas com categorias, Pix fictício, comprovante simulado e histórico.
- Pedidos de oração com novo pedido e visibilidade.
- Escalas de músicos com confirmação e solicitação de substituição.
- Repertório com detalhes, tom, BPM e indicação de conteúdo autorizado.
- Equipes, visitantes, notificações e perfil.
- Dashboard pastoral com métricas e gráficos.
- Visão financeira consolidada sem nomes de ofertantes.

## Tecnologias

- Flutter e Dart com null safety.
- `flutter_riverpod` para estado local.
- `go_router` para navegação.
- `google_fonts` para tipografia.
- `intl` para datas e moeda.
- `fl_chart` para gráficos.
- `dotted_border` para upload simulado.
- `image_picker`, `shared_preferences`, `uuid` preparados para evolução.

## Arquitetura

O projeto usa organização por features:

```text
lib/
  app/
    config/
    router/
    theme/
  core/
    api/
    formatters/
    widgets/
  features/
    authentication/
    canteen/
    events/
    home/
    leadership/
    notices/
    notifications/
    offerings/
    onboarding/
    prayers/
    profile/
    repertoire/
    schedules/
    splash/
    teams/
    visitors/
  shared/
    mock/
    models/
    providers/
```

## Como executar

```bash
cd all_in_app
flutter pub get
flutter run
```

Se a pasta nativa de Android/iOS ainda não existir, execute dentro de `all_in_app`:

```bash
flutter create --platforms=android,ios --org br.com.allinministerio .
flutter pub get
flutter run
```

## Autenticação

O app autentica no Keycloak configurado para o realm `all-in` e client público `all-in-mobile`.

Para rodar no iPhone físico apontando para sua API local:

```bash
flutter run -d 00008130-001479DC2691001C --dart-define=API_BASE_URL=http://192.168.15.4:8080
```

Por padrão, o app infere o Keycloak na mesma máquina da API, usando a porta `8090`.
Se precisar apontar manualmente:

```bash
flutter run \
  --dart-define=API_BASE_URL=http://192.168.15.4:8080 \
  --dart-define=KEYCLOAK_BASE_URL=http://192.168.15.4:8090
```

## Logo

Coloque o arquivo oficial em:

```text
assets/images/logo_all_in.png
```

Enquanto o arquivo não existir, o widget `AllInLogo` renderiza uma marca substituta simples em preto e branco.

## Cores e tema

As cores estão em `lib/app/theme/app_colors.dart`.
Os estilos de texto estão em `lib/app/theme/app_text_styles.dart`.
Espaçamentos e raios estão em `app_spacing.dart` e `app_radius.dart`.

## Dados mockados

Os dados simulados estão centralizados em:

```text
lib/shared/mock/mock_data.dart
```

Para adicionar avisos, eventos, produtos, ofertas, equipes ou músicas, edite as listas desse arquivo.

## Multi-tenant e API futura

O modelo `Church` já contém `id`, `slug`, cores, Pix fictício e módulos habilitados. Os principais modelos usam `churchId`. A integração futura deve substituir os providers/mock repositories por endpoints REST como:

- `POST /auth/login`
- `GET /me`
- `GET /notices`
- `GET /events`
- `GET /canteen/products`
- `POST /canteen/orders`
- `GET /offerings`
- `POST /offerings`
- `POST /offerings/{id}/receipt`
- `GET /prayers`
- `POST /prayers`
- `GET /schedules/me`
- `POST /schedules/{id}/confirm`
- `GET /repertoire`
- `GET /leadership/dashboard`

## Segurança e privacidade

- Pastor vê indicadores consolidados.
- Tesouraria, futuramente, poderá analisar comprovantes.
- Membro vê apenas o próprio histórico.
- Pedidos privados são conceitualmente restritos à equipe pastoral.
- O app não contém chave Pix real, senha real nem dados sensíveis reais.
- Nenhuma senha deve ser armazenada localmente em produção.

## Testes

```bash
flutter test
```

Há testes básicos para formatação de moeda, total de carrinho, filtro de avisos, status de escala, agrupamento de ofertas e renderização de fluxos principais.

## Limitações atuais

- Não há backend.
- Não há autenticação real.
- Não há pagamentos reais.
- Upload de comprovante está simulado visualmente.
- Notificações são locais/mockadas.
- A geração nativa Android/iOS depende do SDK Flutter disponível no ambiente.

## Roadmap

- Criar repositories formais por feature com interfaces REST.
- Implementar autenticação real e refresh token.
- Adicionar painel web administrativo.
- Integrar gateway/Pix real com compliance financeiro.
- Subir uploads de comprovantes para storage seguro.
- Adicionar permissões por papel no backend.
- Expandir testes de widget e integração.
