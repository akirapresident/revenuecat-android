# Instruções Completas - Configuração e Endpoints

## 📋 Índice

1. [Configuração OAuth 2.0](#configuração-oauth-20)
2. [Endpoints da API v2](#endpoints-da-api-v2)
3. [Permissões Necessárias](#permissões-necessárias)
4. [Implementação no Flutter](#implementação-no-flutter)

---

## 🔐 Configuração OAuth 2.0

### Passo 1: Registrar Cliente OAuth com RevenueCat

**IMPORTANTE**: Você precisa entrar em contato com o suporte do RevenueCat para registrar seu aplicativo como cliente OAuth.

#### Informações que você precisa fornecer:

1. **Client Name**: Nome de exibição do seu aplicativo
   - Exemplo: "RevenueCat Mobile App"

2. **Client URI**: URL da página inicial do seu aplicativo
   - Exemplo: `https://yourapp.com` ou `https://github.com/seu-usuario/revenuecat-mobile-app`

3. **Redirect URIs**: URLs de callback válidos para seu aplicativo
   - **Para Flutter Mobile**: Use custom URL schemes
   - **iOS**: `yourapp://oauth/callback` ou `com.yourapp.revenuecat://oauth/callback`
   - **Android**: `yourapp://oauth/callback` ou `com.yourapp.revenuecat://oauth/callback`
   - **Exemplo**: `revenuecatmobile://oauth/callback`

4. **Client Type**: 
   - **Public** (para aplicativos nativos/mobile) ✅ **USE ESTE**
   - Confidential (para aplicativos server-side)

#### Como contatar o suporte:

- **Email**: support@revenuecat.com
- **Assunto**: "OAuth Client Registration Request"
- **Mensagem exemplo**:
  ```
  Olá,
  
  Gostaria de registrar um cliente OAuth para meu aplicativo mobile Flutter.
  
  Informações:
  - Client Name: RevenueCat Mobile App
  - Client URI: https://github.com/seu-usuario/revenuecat-mobile-app
  - Redirect URIs: 
    - revenuecatmobile://oauth/callback
  - Client Type: Public
  
  Obrigado!
  ```

#### Após o registro:

Você receberá:
- **Client ID**: Identificador do seu cliente
- **Client Secret**: (não necessário para clientes públicos, mas pode ser fornecido)

---

### Passo 2: Fluxo OAuth 2.0 (Authorization Code com PKCE)

O RevenueCat usa **Authorization Code flow com PKCE** (obrigatório para clientes públicos).

#### Endpoints OAuth:

- **Authorization**: `https://api.revenuecat.com/oauth2/authorize`
- **Token**: `https://api.revenuecat.com/oauth2/token`

#### Fluxo Completo:

1. **Gerar Code Verifier e Challenge (PKCE)**
2. **Redirecionar usuário para página de autorização**
3. **Receber código de autorização no redirect URI**
4. **Trocar código por tokens de acesso**

---

### Passo 3: Scopes (Permissões) Necessárias

Para o MVP, você precisa solicitar os seguintes scopes:

```
project_configuration:projects:read
project_configuration:apps:read
customer_information:purchases:read
customer_information:subscriptions:read
charts_metrics:overview:read
```

**Scope completo para solicitar**:
```
project_configuration:projects:read project_configuration:apps:read customer_information:purchases:read customer_information:subscriptions:read charts_metrics:overview:read
```

---

### Passo 4: Gerenciamento de Tokens

#### Access Token
- **Lifetime**: 1 hora
- **Uso**: Incluir no header `Authorization: Bearer {access_token}`
- **Prefix**: `atk_`

#### Refresh Token
- **Lifetime**: 1 mês
- **Uso**: Trocar por novo access token quando expirar
- **Prefix**: `rtk_`

#### ⚠️ Token Rotation
Quando você renova tokens, os tokens antigos são revogados. Sempre atualize os tokens armazenados.

---

## 📊 Endpoints da API v2

### Base URL
```
https://api.revenuecat.com/v2
```

### Autenticação
Todos os endpoints requerem o header:
```
Authorization: Bearer {access_token}
```

---

### 1. Listar Projetos

**Endpoint**: `GET /v2/projects`

**Permissão**: `project_configuration:projects:read`

**Resposta**:
```json
{
  "object": "list",
  "items": [
    {
      "id": "proj_abc123",
      "name": "My Project",
      "created_at": 1640995200000
    }
  ],
  "url": "/v2/projects"
}
```

---

### 2. Listar Apps de um Projeto

**Endpoint**: `GET /v2/projects/{project_id}/apps`

**Permissão**: `project_configuration:apps:read`

**Parâmetros de Query**:
- `limit` (opcional): Número de itens (padrão: 20)
- `starting_after` (opcional): Para paginação

**Resposta**:
```json
{
  "object": "list",
  "items": [
    {
      "id": "app_abc123",
      "name": "My iOS App",
      "type": "ios",
      "created_at": 1640995200000,
      "project_id": "proj_abc123"
    }
  ],
  "url": "/v2/projects/proj_abc123/apps"
}
```

---

### 3. Overview Metrics (Métricas da Tela Home)

**Endpoint**: `GET /v2/projects/{project_id}/metrics/overview`

**Permissão**: `charts_metrics:overview:read`

**Rate Limit**: 5 requests por minuto ⚠️

**Parâmetros de Query**:
- `currency` (opcional): Código ISO 4217 (ex: `BRL`, `USD`, `EUR`)

**Resposta**:
```json
{
  "object": "overview_metrics",
  "metrics": [
    {
      // Métricas como MRR, Active Subscriptions, etc.
    }
  ]
}
```

**Nota**: Este endpoint retorna as métricas que aparecem na tela Overview (MRR, Active Subscriptions, Active Trials, etc.)

---

### 4. Listar Subscriptions

**Endpoint**: `GET /v2/projects/{project_id}/subscriptions`

**Permissão**: `customer_information:subscriptions:read`

**Parâmetros de Query**:
- `limit` (opcional): Número de itens (padrão: 20, máximo: 100)
- `starting_after` (opcional): Para paginação
- `expand` (opcional): Campos para expandir (ex: `app`, `product`, `customer`)

**Resposta**:
```json
{
  "object": "list",
  "items": [
    {
      "id": "sub_abc123",
      "status": "active",
      "created_at": 1640995200000,
      "app_id": "app_abc123",
      "product_id": "prod_abc123",
      "customer_id": "cust_abc123",
      "current_period_start": 1640995200000,
      "current_period_end": 1643587200000
    }
  ],
  "url": "/v2/projects/proj_abc123/subscriptions"
}
```

**Status Possíveis**:
- `active` - Assinatura ativa
- `canceled` - Cancelada
- `expired` - Expirada
- `in_grace_period` - Em período de graça
- `in_trial` - Em período de teste

---

### 5. Listar Purchases (Transactions)

**Endpoint**: `GET /v2/projects/{project_id}/purchases`

**Permissão**: `customer_information:purchases:read`

**Parâmetros de Query**:
- `store_purchase_identifier` (opcional): Buscar por identificador da store
- `limit` (opcional): Número de itens
- `starting_after` (opcional): Para paginação

**Resposta**:
```json
{
  "object": "list",
  "items": [
    {
      "id": "purc_abc123",
      "type": "subscription",
      "store": "app_store",
      "store_purchase_identifier": "1000000123456789",
      "purchase_date": 1640995200000,
      "price": 9.99,
      "currency": "USD",
      "product_id": "prod_abc123",
      "app_id": "app_abc123",
      "customer_id": "cust_abc123"
    }
  ],
  "url": "/v2/projects/proj_abc123/purchases"
}
```

**Nota**: Este endpoint retorna as transações que aparecem na tela Transactions.

---

### 6. Detalhes de Purchase

**Endpoint**: `GET /v2/projects/{project_id}/purchases/{purchase_id}`

**Permissão**: `customer_information:purchases:read`

**Resposta**: Objeto de purchase completo

---

## 🔑 Permissões Necessárias (Scopes)

Para o MVP completo, você precisa solicitar estes scopes no OAuth:

| Scope | Descrição | Endpoint |
|-------|-----------|----------|
| `project_configuration:projects:read` | Listar projetos | `/v2/projects` |
| `project_configuration:apps:read` | Ler apps | `/v2/projects/{id}/apps` |
| `customer_information:purchases:read` | Ler purchases/transactions | `/v2/projects/{id}/purchases` |
| `customer_information:subscriptions:read` | Ler subscriptions | `/v2/projects/{id}/subscriptions` |
| `charts_metrics:overview:read` | Ler métricas overview | `/v2/projects/{id}/metrics/overview` |

**Scope completo para solicitar**:
```
project_configuration:projects:read project_configuration:apps:read customer_information:purchases:read customer_information:subscriptions:read charts_metrics:overview:read
```

---

## 📱 Implementação no Flutter

### Dependências Necessárias

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # OAuth e HTTP
  oauth2: ^2.0.2  # Para OAuth 2.0 flow
  http: ^1.1.0    # Para chamadas HTTP
  crypto: ^3.0.3  # Para PKCE (code verifier/challenge)
  url_launcher: ^12.2.0  # Para abrir browser OAuth
  
  # Armazenamento
  flutter_secure_storage: ^9.0.0  # Para tokens
  shared_preferences: ^2.2.2
  
  # Estado
  provider: ^6.1.1
  
  # Navegação
  go_router: ^13.0.0
  
  # Utilitários
  intl: ^0.18.1  # Formatação de datas/moedas
```

### Configuração de URL Schemes

#### iOS (`ios/Runner/Info.plist`)

```xml
<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleTypeRole</key>
    <string>Editor</string>
    <key>CFBundleURLName</key>
    <string>com.yourapp.revenuecat</string>
    <key>CFBundleURLSchemes</key>
    <array>
      <string>revenuecatmobile</string>
    </array>
  </dict>
</array>
```

#### Android (`android/app/src/main/AndroidManifest.xml`)

```xml
<activity
    android:name=".MainActivity"
    ...>
    <intent-filter>
        <action android:name="android.intent.action.VIEW" />
        <category android:name="android.intent.category.DEFAULT" />
        <category android:name="android.intent.category.BROWSABLE" />
        <data
            android:scheme="revenuecatmobile"
            android:host="oauth"
            android:pathPrefix="/callback" />
    </intent-filter>
</activity>
```

---

## 🚀 Próximos Passos

### 1. Registrar OAuth Client
- [ ] Enviar email para support@revenuecat.com
- [ ] Receber Client ID
- [ ] Configurar redirect URI no app

### 2. Implementar OAuth Flow
- [ ] Criar serviço de autenticação
- [ ] Implementar PKCE (code verifier/challenge)
- [ ] Implementar fluxo de autorização
- [ ] Implementar troca de código por tokens
- [ ] Implementar refresh de tokens

### 3. Implementar API Client
- [ ] Criar cliente HTTP
- [ ] Implementar modelos de dados
- [ ] Implementar repositórios
- [ ] Tratamento de erros

### 4. Implementar UI
- [ ] Tela de Login
- [ ] Tela Overview (com métricas)
- [ ] Tela Transactions
- [ ] Bottom Navigation

---

## 📚 Referências

- [RevenueCat OAuth Setup](https://www.revenuecat.com/docs/projects/oauth-setup)
- [RevenueCat OAuth Overview](https://www.revenuecat.com/docs/projects/oauth-overview)
- [RevenueCat API v2 Documentation](https://www.revenuecat.com/docs/api-v2)
- [PKCE RFC 7636](https://tools.ietf.org/html/rfc7636)

---

## ⚠️ Notas Importantes

1. **Rate Limits**:
   - Charts & Metrics: 5 req/min ⚠️ (muito baixo!)
   - Customer Information: 480 req/min
   - Project Configuration: 60 req/min

2. **OAuth é obrigatório**: Não há alternativa para login de usuários. API Keys são apenas para uso server-side.

3. **PKCE é obrigatório**: Para clientes públicos, PKCE é obrigatório.

4. **Tokens expiram**: Access tokens expiram em 1 hora. Implemente refresh automático.

5. **Token Rotation**: Quando renova tokens, os antigos são revogados. Sempre atualize os armazenados.

---

**Última atualização**: 2026-01-06

