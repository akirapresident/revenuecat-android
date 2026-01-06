import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'presentation/providers/auth_provider.dart';
import 'presentation/screens/login/login_screen.dart';
import 'presentation/screens/overview/overview_screen.dart';
import 'services/auth_service.dart';
import 'data/datasources/local/secure_storage.dart';
import 'data/datasources/remote/revenuecat_api_client.dart';
import 'data/repositories/revenuecat_repository.dart';
import 'presentation/providers/overview_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RevenueCatApp());
}

class RevenueCatApp extends StatelessWidget {
  const RevenueCatApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Inicializar dependências
    final secureStorage = SecureStorage();
    final apiClient = RevenueCatApiClient(secureStorage: secureStorage);
    final authService = AuthService(secureStorage: secureStorage, apiClient: apiClient);
    final repository = RevenueCatRepository(apiClient: apiClient);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(authService: authService),
        ),
        ChangeNotifierProxyProvider<AuthProvider, OverviewProvider>(
          create: (_) => OverviewProvider(repository: repository),
          update: (_, authProvider, previous) =>
              previous ?? OverviewProvider(repository: repository),
        ),
      ],
      child: MaterialApp(
        title: 'RevenueCat Mobile',
        theme: AppTheme.darkTheme,
        debugShowCheckedModeBanner: false,
        home: const AuthWrapper(),
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, _) {
        if (authProvider.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (authProvider.isAuthenticated) {
          return const OverviewScreen();
        }

        return const LoginScreen();
      },
    );
  }
}

