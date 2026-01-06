# Planejamento - RevenueCat Mobile App

## 📋 Visão Geral do Projeto

Aplicativo mobile Flutter para iOS e Android que permite aos usuários monitorar suas assinaturas e produtos do RevenueCat através de uma interface minimalista e intuitiva.

## 🎯 Objetivo Principal

Criar um aplicativo similar ao app oficial do RevenueCat, com foco em melhor experiência para Android, permitindo que desenvolvedores acompanhem suas assinaturas, produtos e métricas diretamente do mobile.

---

## 🚀 MVP (Produto Mínimo Viável) - Fase 1

### Funcionalidades Essenciais

1. **Autenticação com RevenueCat**
   - Login OAuth 2.0 do usuário com conta RevenueCat
   - Armazenamento seguro de tokens de acesso
   - Gerenciamento de sessão

2. **Tela Overview (Home) - Principal**
   - Filtro de projetos (horizontal scrollable)
   - Cards de métricas principais:
     - Active Trials
     - Active Subscriptions
     - MRR (Monthly Recurring Revenue)
     - Active Users
   - Seção "Key Metrics" com:
     - Revenue (com % de mudança)
     - New Trials (com % de mudança)
     - Installations (com % de mudança)
   - Seletor de período (Last 28 days / This month)

3. **Tela Transactions**
   - Filtro de projetos
   - Barra de busca (por User ID, Txn ID)
   - Lista de transações agrupadas por data
   - Cada transação mostra: valor, país, horário, product ID, tipo (Purchase/Renewal)

4. **Bottom Navigation**
   - Overview (home)
   - Transactions
   - Charts (lista de gráficos disponíveis)
   - Settings

---

## 📱 Funcionalidades Futuras (Pós-MVP)

- Gráficos e métricas visuais
- Notificações push para eventos de assinatura
- Detalhes completos de cada assinatura
- Filtros e busca avançada
- Exportação de dados
- Múltiplas contas/projetos

---

## 🏗️ Arquitetura Técnica

### Stack Tecnológico

- **Framework**: Flutter (iOS + Android)
- **API**: RevenueCat REST API v2
- **Autenticação**: OAuth 2.0 (Authorization Code com PKCE)
- **Armazenamento Local**: 
  - `flutter_secure_storage` para tokens
  - `shared_preferences` para configurações
- **Gerenciamento de Estado**: Provider ou Riverpod
- **Networking**: `http` ou `dio`
- **Navegação**: `go_router` ou `flutter_navigation`

### Estrutura de Pastas Proposta

```
lib/
├── main.dart
├── core/
│   ├── constants/
│   ├── utils/
│   ├── theme/
│   └── errors/
├── data/
│   ├── models/
│   ├── repositories/
│   └── datasources/
│       ├── local/
│       └── remote/
├── domain/
│   ├── entities/
│   └── usecases/
├── presentation/
│   ├── screens/
│   │   ├── login/
│   │   ├── projects/
│   │   └── subscriptions/
│   ├── widgets/
│   └── providers/
└── services/
    ├── auth_service.dart
    └── api_service.dart
```

---

## 🔐 Autenticação - QUESTÕES A ESCLARECER

### Opções Possíveis:

1. **API Key Manual**
   - Usuário insere sua API key v2 manualmente
   - Armazenada de forma segura no dispositivo
   - ✅ Simples de implementar
   - ❌ Menos seguro, usuário precisa gerar key no dashboard

2. **OAuth 2.0 (se disponível)**
   - Login via webview/SSO do RevenueCat
   - Token de acesso obtido automaticamente
   - ✅ Mais seguro e user-friendly
   - ❌ Requer configuração OAuth no RevenueCat

3. **Personal Access Token**
   - Usuário gera token no dashboard
   - Insere no app
   - ✅ Similar à API key, mas pode ter escopos

**DECISÃO NECESSÁRIA**: Qual método de autenticação será usado?

---

## 📊 Endpoints da API v2 (Relevantes)

### Autenticação
- Base URL: `https://api.revenuecat.com/v2`
- Header: `Authorization: Bearer YOUR_API_KEY`

### Endpoints Principais

1. **Listar Projetos**
   - `GET /v2/projects`
   - Retorna todos os projetos do usuário

2. **Listar Apps de um Projeto**
   - `GET /v2/projects/{project_id}/apps`
   - Retorna apps associados ao projeto

3. **Listar Assinaturas**
   - `GET /v2/projects/{project_id}/subscriptions`
   - Parâmetros: `limit`, `starting_after`, `expand`
   - Retorna lista paginada de assinaturas

4. **Detalhes de Assinatura**
   - `GET /v2/projects/{project_id}/subscriptions/{subscription_id}`
   - Retorna detalhes completos de uma assinatura

### Permissões Necessárias na API Key

- `projects:read`
- `apps:read`
- `subscriptions:read`

---

## 🎨 Design - QUESTÕES A ESCLARECER

### Referências
- Design minimalista similar ao app concorrente mencionado
- Screenshots de referência: [A ADICIONAR]

### Elementos de Design

- **Cores**: [A DEFINIR]
- **Tipografia**: [A DEFINIR]
- **Componentes**: Cards, Listas, Badges de status
- **Tema**: Suporte a dark/light mode

**NECESSÁRIO**: 
- Screenshots ou descrição detalhada do design desejado
- Nome do app concorrente de referência

---

## 📝 Fluxo do Usuário - MVP

### 1. Tela de Login
```
┌─────────────────────┐
│   RevenueCat Logo   │
│                     │
│  [Campo API Key]    │
│  [Botão Login]      │
│                     │
│  Ou                 │
│  [Login OAuth]      │
└─────────────────────┘
```

### 2. Tela de Projetos (se múltiplos)
```
┌─────────────────────┐
│  Meus Projetos      │
│                     │
│  ┌───────────────┐  │
│  │ Projeto 1     │  │
│  │ App: MyApp    │  │
│  └───────────────┘  │
│                     │
│  ┌───────────────┐  │
│  │ Projeto 2     │  │
│  │ App: TestApp  │  │
│  └───────────────┘  │
└─────────────────────┘
```

### 3. Tela de Assinaturas Recentes
```
┌─────────────────────┐
│  Assinaturas        │
│                     │
│  Hoje               │
│  ┌───────────────┐  │
│  │ User: john@... │  │
│  │ Status: Active │  │
│  │ $9.99/mês     │  │
│  └───────────────┘  │
│                     │
│  Ontem              │
│  ┌───────────────┐  │
│  │ User: jane@... │  │
│  │ Status: Active │  │
│  │ $19.99/mês    │  │
│  └───────────────┘  │
└─────────────────────┘
```

---

## ✅ Checklist de Implementação - MVP

### Fase 1: Setup do Projeto
- [ ] Criar projeto Flutter
- [ ] Configurar estrutura de pastas
- [ ] Adicionar dependências (`pubspec.yaml`)
- [ ] Configurar tema e design system
- [ ] Setup de iOS e Android

### Fase 2: Autenticação
- [ ] Implementar tela de login
- [ ] Criar serviço de autenticação
- [ ] Implementar armazenamento seguro de tokens
- [ ] Gerenciamento de sessão

### Fase 3: Integração com API
- [ ] Criar cliente HTTP/API service
- [ ] Implementar modelos de dados (Project, App, Subscription)
- [ ] Criar repositórios
- [ ] Tratamento de erros

### Fase 4: UI - Projetos
- [ ] Tela de listagem de projetos
- [ ] Seleção de projeto
- [ ] Loading states
- [ ] Error states

### Fase 5: UI - Assinaturas
- [ ] Tela de listagem de assinaturas
- [ ] Agrupamento por data
- [ ] Card de assinatura
- [ ] Pull-to-refresh
- [ ] Paginação (se necessário)

### Fase 6: Polimento
- [ ] Tratamento de erros de rede
- [ ] Loading indicators
- [ ] Empty states
- [ ] Testes básicos
- [ ] Ajustes de UI/UX

---

## ✅ Informações Confirmadas

1. **Autenticação**: OAuth 2.0 (RevenueCat suporta Authorization Code com PKCE)
2. **Design**: Baseado nos screenshots fornecidos - Dark theme minimalista
3. **Múltiplos Projetos**: Sim, com filtro horizontal scrollable
4. **Ordem de Implementação**: Login → Overview (Home) → Transactions → Charts

## 🔍 Questões Pendentes

Ver arquivo `DUVIDAS_FINAIS.md` para lista completa de dúvidas que precisam ser esclarecidas antes de começar a implementação.

---

## 📚 Recursos e Referências

- [RevenueCat API v2 Documentation](https://www.revenuecat.com/docs/api-v2)
- [RevenueCat Authentication Guide](https://www.revenuecat.com/docs/projects/authentication)
- [Flutter Documentation](https://flutter.dev/docs)
- [Material Design](https://material.io/design)

---

## 🎯 Próximos Passos

1. **ESCLARECER QUESTÕES PENDENTES** (prioridade máxima)
2. Criar estrutura inicial do projeto Flutter
3. Implementar autenticação (após decisão do método)
4. Criar modelos de dados baseados na API v2
5. Implementar primeira tela (Login)
6. Implementar integração com API
7. Criar UI de assinaturas

---

**Última atualização**: 2026-01-06
**Status**: Planejamento completo. Aguardando respostas das dúvidas finais (ver `DUVIDAS_FINAIS.md`) para iniciar implementação.

