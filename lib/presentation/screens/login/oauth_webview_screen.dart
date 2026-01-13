import 'dart:async';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../../core/theme/app_colors.dart';

class OAuthWebViewScreen extends StatefulWidget {
  final String authUrl;

  const OAuthWebViewScreen({
    super.key,
    required this.authUrl,
  });

  @override
  State<OAuthWebViewScreen> createState() => _OAuthWebViewScreenState();
}

class _OAuthWebViewScreenState extends State<OAuthWebViewScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            setState(() {
              _isLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              _isLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Error loading page: ${error.description}'),
                  backgroundColor: AppColors.error,
                ),
              );
            }
          },
          onUrlChange: (UrlChange change) {
            if (change.url != null) {
              _handleUrlChange(change.url!);
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.authUrl));
  }

  void _handleUrlChange(String url) {
    final uri = Uri.parse(url);
    
    // Verificar se é o redirect URI com código (HTTPS ou custom scheme)
    final isCustomScheme = uri.scheme == 'revenuecatmobile' && 
        uri.host == 'oauth' && 
        uri.path == '/callback';
    
    // Para HTTPS: verificar se a URL contém o caminho de callback OAuth
    // Isso funciona com GitHub Pages: https://akirapresident.github.io/revenuecat-android/oauth/callback
    final isHttpsCallback = uri.scheme == 'https' && 
        uri.host == 'akirapresident.github.io' &&
        uri.path.contains('/oauth/callback');
    
    if (isCustomScheme || isHttpsCallback) {
      final code = uri.queryParameters['code'];
      final error = uri.queryParameters['error'];
      
      if (error != null) {
        // Erro na autorização
        if (mounted) {
          Navigator.of(context).pop(false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Authorization failed: $error'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      } else if (code != null) {
        // Sucesso - processar código
        _processAuthorizationCode(code);
      }
    }
  }

  Future<void> _processAuthorizationCode(String code) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final success = await authProvider.handleAuthorizationCode(code);
    
    if (mounted) {
      Navigator.of(context).pop(success);
      if (!success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authProvider.errorMessage ?? 'Login failed'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login to RevenueCat'),
        backgroundColor: AppColors.backgroundPrimary,
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading)
            const Center(
              child: CircularProgressIndicator(),
            ),
        ],
      ),
    );
  }
}

