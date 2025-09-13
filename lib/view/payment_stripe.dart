import 'package:flutter/material.dart';
import 'package:kids_app/view/homepage_screen.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewCheckoutPage extends StatelessWidget {
  final String checkoutUrl;

  const WebViewCheckoutPage({Key? key, required this.checkoutUrl})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (NavigationRequest request) {
            final url = request.url;

            debugPrint("Navigating to: $url");

            if (url.contains('success')) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HomePageScreen()),
              );
              // });
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Payment was failure.")),
              );
              Navigator.of(context).pop();
            }

            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(checkoutUrl));

    return Scaffold(
      appBar: AppBar(title: const Text("Secure Payment")),
      body: WebViewWidget(controller: controller),
    );
  }
}
