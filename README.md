# Transaction Manager

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![Platform](https://img.shields.io/badge/Platforms-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-blue)
![License](https://img.shields.io/badge/License-MIT-green)
![Status](https://img.shields.io/badge/Status-Em%20desenvolvimento-orange)

Aplicativo Flutter para gerenciamento de transações — um starter app multi-plataforma pensado como base para aplicações de controle financeiro.

## Visão geral
O **Transaction Manager** é um projeto Flutter organizado para rodar em Android, iOS, Web e desktop (Linux, macOS, Windows). Serve como ponto de partida para construir uma app de transações, com estrutura limpa e configuração pronta para desenvolvimento.

## Estrutura do projeto (resumo)
```
transaction-manager/
├── android/
├── ios/
├── web/
├── linux/
├── macos/
├── windows/
├── lib/                # código principal em Dart/Flutter
├── test/               # testes
├── pubspec.yaml        # dependências e configuração
├── analysis_options.yaml
└── README.md
```

## Começando (rápido)
### Pré-requisitos
- Flutter instalado (canal estável)
- SDK Dart compatível com sua versão do Flutter
- Emuladores ou dispositivos para a(s) plataforma(s) alvo

### Instalação e execução
1. Clone o repositório:
   ```bash
   git clone https://github.com/pedromarques-dev/transaction-manager.git
   cd transaction-manager
   ```

2. Instale dependências:
   ```bash
   flutter pub get
   ```

3. Execute:
   - Android / iOS / Desktop:
     ```bash
     flutter run
     ```
   - Web (ex.: Chrome):
     ```bash
     flutter run -d chrome
     ```

## Funcionalidades (base)
- Estrutura multi-plataforma pronta (Android, iOS, Web, Desktop)
- Código fonte em `lib/` organizado para extensão
- `analysis_options.yaml` para lint/consistência
- Exemplo básico de fluxo e UI para transações (ponto de partida)

## Possíveis melhorias / próximos passos
- Persistência local (Hive, SQLite, SharedPreferences)
- Autenticação (Firebase Auth, OAuth, etc.)
- Backend para sincronização (REST / GraphQL)
- Filtros, categorias, relatórios e gráficos (recharts ou custom widgets)
- Testes automatizados (unitários, widget, integração)
- Internacionalização (i18n) e suporte a moedas/formatos locais
- Integração CI/CD e badges no README

## Boas práticas incluídas
- Arquitetura preparada para escalar (separação de camadas)
- Lint/analysis para manter consistência de código
- Multiplataforma habilitada no projeto Flutter

## Como contribuir
1. Fork + branch com nome descritivo (`feature/nova-funcionalidade`).
2. Commit com mensagens claras.
3. Abra um Pull Request descrevendo a mudança.
4. Seguir as regras de lint e rodar `flutter test` quando aplicável.

## Licença
Adicione sua licença preferida (ex.: MIT). Atualmente o repositório não inclui um arquivo `LICENSE` — se quiser, eu posso gerar um `LICENSE` (MIT, Apache-2.0, etc.).
