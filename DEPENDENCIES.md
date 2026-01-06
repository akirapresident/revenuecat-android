# Dependências do Projeto - RevenueCat Mobile App

## 📦 Dependências Principais

### Networking
```yaml
http: ^1.1.0
# ou
dio: ^5.4.0  # Alternativa mais robusta com interceptors, cache, etc.
```

### Armazenamento Seguro
```yaml
flutter_secure_storage: ^9.0.0  # Para armazenar API keys/tokens
shared_preferences: ^2.2.2      # Para configurações gerais
```

### Gerenciamento de Estado
```yaml
# Opção 1: Provider (mais simples)
provider: ^6.1.1

# Opção 2: Riverpod (mais moderno e type-safe)
flutter_riverpod: ^2.4.9
riverpod_annotation: ^2.3.3
```

### Navegação
```yaml
# Opção 1: go_router (recomendado para Flutter 3.0+)
go_router: ^13.0.0

# Opção 2: Navigator tradicional
# (já incluído no Flutter)
```

### Serialização JSON
```yaml
json_annotation: ^4.8.1
json_serializable: ^6.7.1
build_runner: ^2.4.7  # Para gerar código
```

### UI/UX
```yaml
flutter_svg: ^2.0.9           # Para ícones SVG
cached_network_image: ^3.3.0  # Para imagens (se necessário)
pull_to_refresh: ^2.0.0       # Pull to refresh
shimmer: ^3.0.0               # Loading shimmer effect
intl: ^0.18.1                 # Formatação de datas/números
```

### Utilitários
```yaml
equatable: ^2.0.5             # Comparação de objetos
freezed_annotation: ^2.4.1    # Imutabilidade (opcional)
freezed: ^2.4.6               # Code generation (opcional)
```

### Testes (Development)
```yaml
flutter_test:
  sdk: flutter
mockito: ^5.4.4
build_runner: ^2.4.7
```

---

## 📝 Exemplo de `pubspec.yaml` Completo

```yaml
name: revenuecat_mobile_app
description: Aplicativo mobile para monitorar assinaturas do RevenueCat
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter

  # Networking
  http: ^1.1.0
  
  # Armazenamento
  flutter_secure_storage: ^9.0.0
  shared_preferences: ^2.2.2
  
  # Estado
  provider: ^6.1.1
  
  # Navegação
  go_router: ^13.0.0
  
  # JSON
  json_annotation: ^4.8.1
  
  # UI
  intl: ^0.18.1
  pull_to_refresh: ^2.0.0
  
  # Utilitários
  equatable: ^2.0.5

dev_dependencies:
  flutter_test:
    sdk: flutter
  
  flutter_lints: ^3.0.0
  json_serializable: ^6.7.1
  build_runner: ^2.4.7

flutter:
  uses-material-design: true
  
  # assets:
  #   - images/
  #   - icons/
```

---

## 🔧 Dependências Opcionais (Futuras)

### Gráficos (Fase 2)
```yaml
fl_chart: ^0.65.0
syncfusion_flutter_charts: ^24.1.41
```

### Notificações Push (Fase 3)
```yaml
firebase_core: ^2.24.2
firebase_messaging: ^14.7.9
```

### Localização (se necessário)
```yaml
flutter_localizations:
  sdk: flutter
intl: ^0.18.1
```

### Logging
```yaml
logger: ^2.0.2
```

### Validação de Formulários
```yaml
flutter_form_builder: ^9.1.1
form_builder_validators: ^9.1.0
```

---

## 📱 Configurações de Plataforma

### Android (`android/app/build.gradle`)
```gradle
android {
    compileSdkVersion 34
    
    defaultConfig {
        minSdkVersion 21
        targetSdkVersion 34
        // ...
    }
}
```

### iOS (`ios/Podfile`)
```ruby
platform :ios, '12.0'
```

### Permissões Android (`android/app/src/main/AndroidManifest.xml`)
```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

### Permissões iOS (`ios/Runner/Info.plist`)
```xml
<key>NSAppTransportSecurity</key>
<dict>
    <key>NSAllowsArbitraryLoads</key>
    <false/>
</dict>
```

---

## 🚀 Comandos de Instalação

```bash
# Instalar dependências
flutter pub get

# Gerar código (se usar json_serializable)
flutter pub run build_runner build --delete-conflicting-outputs

# Executar app
flutter run

# Build para Android
flutter build apk

# Build para iOS
flutter build ios
```

---

## 📚 Versões Recomendadas

- **Flutter SDK**: >=3.0.0
- **Dart SDK**: >=3.0.0
- **Android**: minSdkVersion 21 (Android 5.0)
- **iOS**: iOS 12.0+

---

## ⚠️ Notas Importantes

1. **flutter_secure_storage** requer configuração adicional:
   - Android: Pode precisar de `minSdkVersion 18+`
   - iOS: Funciona nativamente

2. **go_router** é recomendado para navegação declarativa, mas pode usar Navigator tradicional se preferir

3. **provider** vs **riverpod**: 
   - Provider é mais simples e amplamente usado
   - Riverpod é mais moderno, type-safe e recomendado para projetos novos

4. **http** vs **dio**:
   - `http` é mais leve e simples
   - `dio` oferece mais recursos (interceptors, cache, etc.) mas é mais pesado

---

**Última atualização**: 2026-01-06

