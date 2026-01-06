# Solução de Autenticação - Login com Credenciais

## Problema Identificado

- API Keys são por **projeto**, não por **conta de usuário**
- O app precisa listar **TODOS os projetos** da conta
- API Key não permite acesso a múltiplos projetos

## Solução: OAuth 2.0 com UI de Login Direto

O RevenueCat oferece OAuth 2.0, mas podemos criar uma experiência de usuário que parece login direto (email/senha), enquanto por trás executa o fluxo OAuth.

### Opção 1: OAuth 2.0 com WebView (Recomendado)

**Como funciona:**
1. Usuário insere email/senha na tela do app
2. Abre WebView com página de login do RevenueCat
3. Usuário faz login (pode incluir 2FA)
4. App captura o código de autorização
5. Troca código por access token
6. Salva apenas o access token (não as credenciais)

**Vantagens:**
- Seguro (credenciais nunca passam pelo app)
- Suporta 2FA automaticamente
- Usa infraestrutura oficial do RevenueCat

### Opção 2: OAuth 2.0 com URL Scheme (Alternativa)

**Como funciona:**
1. Usuário clica em "Login"
2. Abre browser/Safari com página OAuth do RevenueCat
3. Usuário faz login
4. RevenueCat redireciona para `revenuecatmobile://oauth/callback?code=...`
5. App captura o código
6. Troca código por access token

**Vantagens:**
- Mais simples de implementar
- Usa browser nativo (mais seguro)

## Implementação Recomendada

Vamos usar **Opção 1 (WebView)** porque:
- Melhor UX (tudo dentro do app)
- Suporta 2FA sem problemas
- Mais controle sobre a experiência

## Fluxo Técnico

```
1. Usuário insere email/senha no app
2. App abre WebView com:
   https://api.revenuecat.com/oauth2/authorize?
     client_id=SEU_CLIENT_ID&
     response_type=code&
     redirect_uri=revenuecatmobile://oauth/callback&
     scope=project_configuration:projects:read ...&
     code_challenge=PKCE_CHALLENGE&
     code_challenge_method=S256

3. Usuário faz login no WebView (RevenueCat cuida disso)
4. RevenueCat redireciona para: revenuecatmobile://oauth/callback?code=AUTH_CODE
5. App intercepta o redirect e captura o código
6. App troca código por token:
   POST https://api.revenuecat.com/oauth2/token
   {
     grant_type: authorization_code,
     code: AUTH_CODE,
     redirect_uri: revenuecatmobile://oauth/callback,
     client_id: SEU_CLIENT_ID,
     code_verifier: PKCE_VERIFIER
   }

7. App recebe:
   {
     access_token: "atk_...",
     refresh_token: "rtk_...",
     expires_in: 3600
   }

8. App salva access_token e refresh_token
9. Usa access_token para todas as chamadas API
```

## Próximos Passos

1. **Registrar OAuth Client** (você precisa fazer):
   - Email para support@revenuecat.com
   - Informar: Client Name, Redirect URI, Client Type (Public)

2. **Após receber Client ID**:
   - Implementar WebView com OAuth flow
   - Implementar PKCE (code verifier/challenge)
   - Implementar captura de redirect
   - Implementar troca de código por token
   - Implementar refresh token automático

## Mudanças Necessárias no Código

1. **Tela de Login**: Mudar de API Key para Email/Password
2. **AuthService**: Implementar OAuth flow ao invés de validação de API Key
3. **SecureStorage**: Salvar access_token e refresh_token ao invés de API Key
4. **ApiClient**: Usar access_token ao invés de API Key
5. **Adicionar**: WebView para OAuth, PKCE helper, Token refresh logic

## Dependências Adicionais

```yaml
webview_flutter: ^4.4.2  # Para WebView OAuth
crypto: ^3.0.3          # Para PKCE
url_launcher: ^12.2.0   # Alternativa (se usar browser)
```

## Nota Importante

**As credenciais (email/senha) NÃO são armazenadas** - apenas o access token é salvo. Isso é seguro e alinhado com o que o concorrente faz.

