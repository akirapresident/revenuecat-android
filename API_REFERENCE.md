# RevenueCat API v2 - Referência Técnica

## 🔗 Base URL
```
https://api.revenuecat.com/v2
```

## 🔐 Autenticação

### Header Obrigatório
```
Authorization: Bearer YOUR_API_KEY
```

### Tipos de API Keys
- **Public Key**: Para operações de leitura (não recomendado para este app)
- **Secret Key**: Para operações completas (recomendado)
- **Versão**: Deve ser v2 (API v1 keys não funcionam com v2)

### Permissões Necessárias
Para o MVP, a API key precisa ter as seguintes permissões:
- `projects:read` - Ler projetos
- `apps:read` - Ler aplicativos
- `subscriptions:read` - Ler assinaturas

---

## 📋 Endpoints Relevantes

### 1. Listar Projetos
```
GET /v2/projects
```

**Resposta de Exemplo:**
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

**Permissões**: `projects:read`

---

### 2. Listar Apps de um Projeto
```
GET /v2/projects/{project_id}/apps
```

**Parâmetros de Query:**
- `limit` (opcional): Número de itens por página (padrão: 20)
- `starting_after` (opcional): ID do último item da página anterior (para paginação)

**Resposta de Exemplo:**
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
  "url": "/v2/projects/proj_abc123/apps",
  "next_page": "/v2/projects/proj_abc123/apps?starting_after=app_abc123"
}
```

**Permissões**: `apps:read`

---

### 3. Listar Assinaturas
```
GET /v2/projects/{project_id}/subscriptions
```

**Parâmetros de Query:**
- `limit` (opcional): Número de itens por página (padrão: 20, máximo: 100)
- `starting_after` (opcional): ID da última assinatura da página anterior
- `expand` (opcional): Campos para expandir (ex: `app`, `product`, `customer`)

**Exemplo de Request:**
```
GET /v2/projects/proj_abc123/subscriptions?limit=50&expand=app,product
```

**Resposta de Exemplo:**
```json
{
  "object": "list",
  "items": [
    {
      "id": "sub_abc123",
      "object": "subscription",
      "status": "active",
      "created_at": 1640995200000,
      "updated_at": 1641081600000,
      "app_id": "app_abc123",
      "product_id": "prod_abc123",
      "customer_id": "cust_abc123",
      "current_period_start": 1640995200000,
      "current_period_end": 1643587200000,
      "cancel_at_period_end": false,
      "app": {
        "id": "app_abc123",
        "name": "My iOS App",
        "type": "ios"
      },
      "product": {
        "id": "prod_abc123",
        "store_identifier": "premium_monthly",
        "type": "subscription"
      }
    }
  ],
  "url": "/v2/projects/proj_abc123/subscriptions",
  "next_page": "/v2/projects/proj_abc123/subscriptions?starting_after=sub_abc123"
}
```

**Permissões**: `subscriptions:read`

**Status Possíveis:**
- `active` - Assinatura ativa
- `canceled` - Cancelada
- `expired` - Expirada
- `in_grace_period` - Em período de graça
- `in_trial` - Em período de teste

---

### 4. Detalhes de Assinatura
```
GET /v2/projects/{project_id}/subscriptions/{subscription_id}
```

**Parâmetros de Query:**
- `expand` (opcional): Campos para expandir

**Resposta**: Objeto de assinatura completo (similar ao item da lista acima)

**Permissões**: `subscriptions:read`

---

## 📊 Paginação

Todos os endpoints de lista suportam paginação usando:
- `limit`: Número de itens por página (padrão: 20)
- `starting_after`: ID do último item da página anterior

A resposta inclui:
- `items`: Array de itens
- `next_page`: URL da próxima página (se houver)
- `url`: URL base do endpoint

**Exemplo de Paginação:**
```dart
// Primeira página
GET /v2/projects/proj_abc123/subscriptions?limit=20

// Segunda página (usando next_page da resposta anterior)
GET /v2/projects/proj_abc123/subscriptions?starting_after=sub_xyz789&limit=20
```

---

## ⚠️ Rate Limits

### Limites por Domínio

| Domínio | Limite (req/min) |
|---------|------------------|
| Customer Information | 480 |
| Charts & Metrics | 5 |
| Project Configuration | 60 |
| Subscriptions (assumido) | 480 |

### Headers de Rate Limit

Respostas incluem:
- `RevenueCat-Rate-Limit-Current-Usage`: Requisições usadas no período atual
- `RevenueCat-Rate-Limit-Current-Limit`: Limite total por minuto

### Erro de Rate Limit (429)
```json
{
  "type": "rate_limit_error",
  "message": "Rate limit exceeded",
  "retryable": true,
  "doc_url": "https://errors.rev.cat/rate-limit-error",
  "backoff_ms": 1000
}
```

Header `Retry-After` indica segundos para aguardar.

---

## 🚨 Tratamento de Erros

### Códigos HTTP Comuns

- `200 OK`: Sucesso
- `201 Created`: Entidade criada
- `400 Bad Request`: Erro do cliente
- `401 Unauthorized`: Não autenticado (API key inválida)
- `403 Forbidden`: Sem permissão
- `404 Not Found`: Recurso não encontrado
- `429 Too Many Requests`: Rate limit excedido
- `500 Internal Server Error`: Erro do servidor

### Formato de Erro
```json
{
  "type": "parameter_error",
  "param": "project_id",
  "message": "id is too long",
  "retryable": false,
  "doc_url": "https://errors.rev.cat/parameter-error"
}
```

---

## 📝 Modelos de Dados (Dart)

### Project
```dart
class Project {
  final String id;
  final String name;
  final int createdAt;
  
  Project({
    required this.id,
    required this.name,
    required this.createdAt,
  });
  
  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'],
      name: json['name'],
      createdAt: json['created_at'],
    );
  }
}
```

### App
```dart
class App {
  final String id;
  final String name;
  final String type; // 'ios', 'android', etc.
  final int createdAt;
  final String projectId;
  
  App({
    required this.id,
    required this.name,
    required this.type,
    required this.createdAt,
    required this.projectId,
  });
  
  factory App.fromJson(Map<String, dynamic> json) {
    return App(
      id: json['id'],
      name: json['name'],
      type: json['type'],
      createdAt: json['created_at'],
      projectId: json['project_id'],
    );
  }
}
```

### Subscription
```dart
class Subscription {
  final String id;
  final String status; // 'active', 'canceled', etc.
  final int createdAt;
  final int updatedAt;
  final String appId;
  final String productId;
  final String customerId;
  final int currentPeriodStart;
  final int currentPeriodEnd;
  final bool cancelAtPeriodEnd;
  final App? app; // Se expandido
  final Product? product; // Se expandido
  
  Subscription({
    required this.id,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.appId,
    required this.productId,
    required this.customerId,
    required this.currentPeriodStart,
    required this.currentPeriodEnd,
    required this.cancelAtPeriodEnd,
    this.app,
    this.product,
  });
  
  factory Subscription.fromJson(Map<String, dynamic> json) {
    return Subscription(
      id: json['id'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      appId: json['app_id'],
      productId: json['product_id'],
      customerId: json['customer_id'],
      currentPeriodStart: json['current_period_start'],
      currentPeriodEnd: json['current_period_end'],
      cancelAtPeriodEnd: json['cancel_at_period_end'] ?? false,
      app: json['app'] != null ? App.fromJson(json['app']) : null,
      product: json['product'] != null ? Product.fromJson(json['product']) : null,
    );
  }
}
```

### List Response
```dart
class ListResponse<T> {
  final String object;
  final List<T> items;
  final String? nextPage;
  final String url;
  
  ListResponse({
    required this.object,
    required this.items,
    this.nextPage,
    required this.url,
  });
  
  factory ListResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    return ListResponse<T>(
      object: json['object'],
      items: (json['items'] as List)
          .map((item) => fromJsonT(item as Map<String, dynamic>))
          .toList(),
      nextPage: json['next_page'],
      url: json['url'],
    );
  }
}
```

---

## 🔧 Exemplo de Cliente HTTP (Dart)

```dart
import 'package:http/http.dart' as http;
import 'dart:convert';

class RevenueCatApiClient {
  final String baseUrl = 'https://api.revenuecat.com/v2';
  final String apiKey;
  
  RevenueCatApiClient(this.apiKey);
  
  Map<String, String> get _headers => {
    'Authorization': 'Bearer $apiKey',
    'Content-Type': 'application/json',
  };
  
  Future<ListResponse<Project>> getProjects() async {
    final response = await http.get(
      Uri.parse('$baseUrl/projects'),
      headers: _headers,
    );
    
    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return ListResponse.fromJson(
        json,
        (item) => Project.fromJson(item),
      );
    } else {
      throw Exception('Failed to load projects: ${response.statusCode}');
    }
  }
  
  Future<ListResponse<Subscription>> getSubscriptions(
    String projectId, {
    int limit = 20,
    String? startingAfter,
  }) async {
    var uri = Uri.parse('$baseUrl/projects/$projectId/subscriptions')
        .replace(queryParameters: {
      'limit': limit.toString(),
      if (startingAfter != null) 'starting_after': startingAfter,
      'expand': 'app,product',
    });
    
    final response = await http.get(uri, headers: _headers);
    
    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return ListResponse.fromJson(
        json,
        (item) => Subscription.fromJson(item),
      );
    } else {
      throw Exception('Failed to load subscriptions: ${response.statusCode}');
    }
  }
}
```

---

## 📚 Recursos Adicionais

- [API v2 Documentation](https://www.revenuecat.com/docs/api-v2)
- [Authentication Guide](https://www.revenuecat.com/docs/projects/authentication)
- [Error Types](https://www.revenuecat.com/docs/api-v2#tag/Error-Handling/Error-Types)

---

**Nota**: Esta documentação é baseada na API v2 do RevenueCat. Alguns endpoints podem estar em desenvolvimento e podem não estar disponíveis ainda. Sempre consulte a documentação oficial para informações mais atualizadas.

