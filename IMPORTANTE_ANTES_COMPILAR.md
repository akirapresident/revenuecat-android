# ⚠️ IMPORTANTE: Antes de Compilar

## Configuração Necessária

### 1. Registrar OAuth Client com RevenueCat

**Você PRECISA fazer isso antes de compilar:**

1. Enviar email para **support@revenuecat.com** com:
   - **Assunto**: "OAuth Client Registration Request"
   - **Conteúdo**:
     ```
     Olá,
     
     Gostaria de registrar um cliente OAuth para meu aplicativo mobile Flutter.
     
     Informações:
     - Client Name: RevenueCat Mobile App
     - Client URI: https://github.com/seu-usuario/revenuecat-mobile-app (ou seu site)
     - Redirect URIs: 
       - revenuecatmobile://oauth/callback
     - Client Type: Public
     
     Obrigado!
     ```

2. Aguardar resposta com o **Client ID**

3. Após receber o Client ID, atualizar o arquivo:
   - `lib/core/constants/api_constants.dart`
   - Linha: `static const String clientId = 'YOUR_CLIENT_ID';`
   - Substituir `YOUR_CLIENT_ID` pelo Client ID recebido

### 2. Atualizar Client ID no Código

**Arquivo**: `lib/core/constants/api_constants.dart`

```dart
// ANTES:
static const String clientId = 'YOUR_CLIENT_ID';

// DEPOIS (com o Client ID recebido):
static const String clientId = 'seu_client_id_aqui';
```

## Como Funciona Agora

1. **Tela de Login**: Usuário vê "Let's Begin" e clica em "Continue"
2. **WebView OAuth**: Abre WebView com página de login do RevenueCat
3. **Login**: Usuário faz login no RevenueCat (incluindo 2FA se necessário)
4. **Redirect**: RevenueCat redireciona para `revenuecatmobile://oauth/callback?code=...`
5. **Token Exchange**: App troca código por access token
6. **Armazenamento**: Apenas access token é salvo (credenciais NÃO são armazenadas)
7. **Uso**: Access token é usado para todas as chamadas API

## Vantagens

- ✅ Acessa TODOS os projetos da conta (não apenas um)
- ✅ Credenciais nunca passam pelo app (seguro)
- ✅ Suporta 2FA automaticamente
- ✅ Tokens com expiração e refresh automático

## Status Atual

- ✅ Código OAuth implementado
- ✅ WebView configurado
- ✅ PKCE implementado
- ✅ URL scheme configurado (iOS)
- ⚠️ **PENDENTE**: Registrar OAuth Client e atualizar Client ID

## Próximo Passo

**Registrar OAuth Client** → **Receber Client ID** → **Atualizar código** → **Compilar e testar**

