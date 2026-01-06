# RevenueCat Mobile App

Aplicativo mobile Flutter para iOS e Android que permite monitorar assinaturas e produtos do RevenueCat através de uma interface minimalista e intuitiva.

## MVP Implementado

- ✅ Login com API Key manual
- ✅ Tela Overview/Home com métricas
- ✅ Filtro de projetos
- ✅ Cards de métricas (Active Trials, Active Subscriptions, MRR, Active Users)
- ✅ Seção Key Metrics (Revenue, New Trials, Installations)
- ✅ Seleção de período (Last 28 days / This month)
- ✅ Pull to refresh

## Como Executar

1. Instalar dependências:
```bash
flutter pub get
```

2. Executar no dispositivo/emulador:
```bash
flutter run
```

## Estrutura do Projeto

```
lib/
├── main.dart
├── core/
│   ├── constants/      # Constantes da API
│   ├── theme/          # Tema e cores
│   └── utils/          # Utilitários
├── data/
│   ├── models/         # Modelos de dados
│   ├── repositories/   # Repositórios
│   └── datasources/    # Fontes de dados (local/remote)
├── presentation/
│   ├── screens/        # Telas
│   ├── widgets/        # Widgets reutilizáveis
│   └── providers/      # Providers (estado)
└── services/           # Serviços (auth, etc)
```

## Autenticação

O app usa API Key manual do RevenueCat. O usuário precisa inserir sua API Key v2 na tela de login.

Para obter uma API Key:
1. Acesse o dashboard do RevenueCat
2. Vá em Project Settings > API Keys
3. Crie uma nova API Key v2 com as permissões necessárias:
   - `project_configuration:projects:read`
   - `project_configuration:apps:read`
   - `charts_metrics:overview:read`

## Próximos Passos

- Tela Transactions
- Bottom Navigation
- Tela Settings
- OAuth 2.0 (substituir API Key manual)

