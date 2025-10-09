import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewScreen extends StatefulWidget {
  const WebViewScreen({super.key});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late final WebViewController _controller;
  double _loadingProgress = 0;
  bool _hasError = false;
  bool _canGoBack = false;
  bool _canGoForward = false;
  String _currentUrl = 'https://bom88.com';

  @override
  void initState() {
    super.initState();
    _initializeWebView();
    _setFullScreen();
  }

  void _setFullScreen() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
    );
  }

  void _initializeWebView() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..enableZoom(true)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            setState(() {
              _loadingProgress = progress / 100;
              if (progress == 100) {
                _updateNavigationState();
              }
            });
          },
          onPageStarted: (String url) {
            setState(() {
              _loadingProgress = 0;
              _hasError = false;
              _currentUrl = url;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              _loadingProgress = 1.0;
            });
            _updateNavigationState();
          },
          onWebResourceError: (WebResourceError error) {
            debugPrint('WebView error: ${error.description}');
            setState(() {
              _hasError = true;
            });
          },
          onNavigationRequest: (NavigationRequest request) {
            // Cho phép tất cả các navigation
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(_currentUrl));
  }

  Future<void> _updateNavigationState() async {
    final canGoBack = await _controller.canGoBack();
    final canGoForward = await _controller.canGoForward();
    setState(() {
      _canGoBack = canGoBack;
      _canGoForward = canGoForward;
    });
  }

  Future<void> _refresh() async {
    await _controller.reload();
  }

  Future<bool> _onWillPop() async {
    if (_canGoBack) {
      await _controller.goBack();
      return false;
    }
    return true;
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
    );
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          top: false,
          bottom: false,
          child: Column(
            children: [
              // Progress bar
              if (_loadingProgress < 1.0)
                LinearProgressIndicator(
                  value: _loadingProgress,
                  backgroundColor: Colors.grey[200],
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
                  minHeight: 3,
                ),
              
              // WebView content
              Expanded(
                child: _hasError
                    ? _buildErrorView()
                    : RefreshIndicator(
                        onRefresh: _refresh,
                        child: WebViewWidget(controller: _controller),
                      ),
              ),
            ],
          ),
        ),
        
        // Floating navigation buttons (optional - comment out if not needed)
        floatingActionButton: _buildNavigationButtons(),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      ),
    );
  }

  Widget _buildErrorView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 64,
            color: Colors.red,
          ),
          const SizedBox(height: 16),
          const Text(
            'Không thể tải trang',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Vui lòng kiểm tra kết nối internet',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _refresh,
            icon: const Icon(Icons.refresh),
            label: const Text('Thử lại'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget? _buildNavigationButtons() {
    // Comment out return null to hide navigation buttons
    // return null;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Back button
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: _canGoBack
                ? () => _controller.goBack()
                : null,
            color: _canGoBack ? Colors.white : Colors.grey,
          ),
          
          const SizedBox(width: 8),
          
          // Forward button
          IconButton(
            icon: const Icon(Icons.arrow_forward, color: Colors.white),
            onPressed: _canGoForward
                ? () => _controller.goForward()
                : null,
            color: _canGoForward ? Colors.white : Colors.grey,
          ),
          
          const SizedBox(width: 8),
          
          // Refresh button
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _refresh,
          ),
          
          const SizedBox(width: 8),
          
          // Home button
          IconButton(
            icon: const Icon(Icons.home, color: Colors.white),
            onPressed: () {
              _controller.loadRequest(Uri.parse('https://bom88.com'));
            },
          ),
        ],
      ),
    );
  }
}
