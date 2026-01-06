# Dúvidas Finais Antes de Começar a Implementação

## ✅ Informações Confirmadas

1. **Autenticação**: OAuth 2.0 (RevenueCat suporta!)
   - Fluxo: Authorization Code com PKCE
   - Requer registro do cliente OAuth com o suporte do RevenueCat
   - Tokens de acesso com expiração automática

2. **Múltiplos Projetos**: Sim, usuário pode ter múltiplos projetos
   - Filtro horizontal scrollable no topo das telas

3. **Ordem de Implementação**: Login → Projetos → Overview (Home)

4. **Design**: Baseado nos screenshots fornecidos
   - Dark theme
   - Design minimalista
   - Bottom navigation com 4 tabs

---

## ✅ Respostas Encontradas

### 1. OAuth Setup
**Resposta**: Você precisa registrar um cliente OAuth com o RevenueCat.

**Instruções completas**: Ver arquivo `INSTRUCOES_COMPLETAS.md` seção "Configuração OAuth 2.0"

**Resumo**:
- Contatar support@revenuecat.com
- Fornecer: Client Name, Client URI, Redirect URIs, Client Type (Public)
- Receber: Client ID (e opcionalmente Client Secret)
- Redirect URI sugerido: `revenuecatmobile://oauth/callback`

---

### 2. Endpoints de Métricas
**Resposta**: ✅ Encontrado!

**Endpoint Principal**: `GET /v2/projects/{project_id}/metrics/overview`

- **Permissão**: `charts_metrics:overview:read`
- **Rate Limit**: 5 requests por minuto ⚠️
- **Parâmetro opcional**: `currency` (ex: `BRL`, `USD`)

Este endpoint retorna todas as métricas da tela Overview (MRR, Active Subscriptions, Active Trials, Revenue, etc.) em um único objeto.

**Detalhes completos**: Ver arquivo `INSTRUCOES_COMPLETAS.md` seção "3. Overview Metrics"

---

### 3. Transactions vs Subscriptions
**Resposta**: ✅ Encontrado!

**Endpoint**: `GET /v2/projects/{project_id}/purchases`

- **Permissão**: `customer_information:purchases:read`
- **Rate Limit**: 480 requests por minuto
- **Parâmetros opcionais**: 
  - `store_purchase_identifier`: Buscar por ID da store
  - `limit`: Paginação
  - `starting_after`: Paginação

Este endpoint retorna as transações (purchases) que aparecem na tela Transactions, incluindo:
- Valores e moedas
- Product IDs
- Tipos (Purchase, Renewal, etc.)
- Datas e horários
- Informações da store

**Detalhes completos**: Ver arquivo `INSTRUCOES_COMPLETAS.md` seção "5. Listar Purchases (Transactions)"

---

### 4. Charts Screen
**Resposta**: ✅ Confirmado - NÃO faz parte do MVP

Conforme sua resposta, os gráficos detalhados não fazem parte do MVP. Podemos deixar a tela Charts vazia ou com lista básica para implementação futura.

---

### 5. Dados de Teste
**Resposta**: ✅ Confirmado - Você tem uma conta RevenueCat com dados para testar

Perfeito! Isso facilitará muito o desenvolvimento e testes.

---

### 6. Formato de Moeda
**Pergunta**: O app deve suportar múltiplas moedas ou apenas Real (R$)?

Nos screenshots vejo R$ (Real brasileiro) e também bandeiras de outros países (US).

**Ação Necessária**: Confirmar se precisa de suporte multi-moeda ou se podemos começar apenas com formatação de moeda baseada nos dados da API.

---

### 7. Timezone
**Pergunta**: Como tratar timezones?

As datas e horários devem ser exibidos em:
- UTC?
- Timezone local do dispositivo?
- Timezone configurado no RevenueCat?

**Ação Necessária**: Definir estratégia de timezone.

---

### 8. Paginação
**Pergunta**: Quantos itens carregar por vez?

Para Transactions e outras listas:
- Carregar tudo de uma vez?
- Paginação infinita (scroll)?
- Paginação com botão "Load More"?

**Ação Necessária**: Definir estratégia de paginação.

---

### 9. Cache/Offline
**Pergunta**: O app precisa funcionar offline?

- Cachear dados localmente?
- Mostrar dados em cache quando offline?
- Ou apenas funcionar com conexão?

**Ação Necessária**: Definir se offline é necessário no MVP.

---

### 10. Settings Screen
**Pergunta**: O que deve ter na tela Settings?

No MVP, a tela Settings pode ter:
- Logout
- Sobre o app
- Versão
- Ou deixar vazia por enquanto?

**Ação Necessária**: Definir conteúdo mínimo da tela Settings.

---

## 🎯 Próximos Passos Após Respostas

1. **Se OAuth já configurado**:
   - Começar implementação imediatamente
   - Criar estrutura do projeto Flutter
   - Implementar OAuth flow

2. **Se OAuth não configurado**:
   - Você precisa registrar primeiro
   - Enquanto isso, posso criar estrutura e implementar outras partes
   - Ou criar versão temporária com API Key manual para desenvolvimento

3. **Após esclarecer endpoints**:
   - Criar modelos de dados
   - Implementar serviços de API
   - Criar telas com dados reais

---

## ✅ Resumo - Status das Dúvidas

**RESOLVIDO**:
- [x] OAuth: Instruções completas em `INSTRUCOES_COMPLETAS.md`
- [x] Endpoints para métricas: `GET /v2/projects/{project_id}/metrics/overview`
- [x] Endpoints para Transactions: `GET /v2/projects/{project_id}/purchases`
- [x] Dados de teste: Você tem conta com dados
- [x] Charts: Não faz parte do MVP

**A DEFINIR (pode ser durante desenvolvimento)**:
- [ ] Estratégia de paginação (infinite scroll ou load more)
- [ ] Conteúdo da tela Settings (logout, sobre, versão)
- [ ] Suporte multi-moeda (formatação baseada nos dados da API)
- [ ] Estratégia de timezone (timezone local do dispositivo)
- [ ] Funcionalidade offline (cache básico ou não)

---

## 🎯 Próximos Passos

1. **Registrar OAuth Client** (você precisa fazer):
   - Enviar email para support@revenuecat.com
   - Seguir instruções em `INSTRUCOES_COMPLETAS.md`
   - Receber Client ID

2. **Após receber Client ID**:
   - Posso começar a implementação imediatamente
   - Criar estrutura do projeto Flutter
   - Implementar OAuth flow
   - Implementar integração com API
   - Criar telas do MVP

**Tudo documentado e pronto para começar! 🚀**

Ver arquivo `INSTRUCOES_COMPLETAS.md` para todas as instruções detalhadas.

