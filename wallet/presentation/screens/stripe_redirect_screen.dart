import 'package:famville_app/common/consts/app_consts.dart';
import 'package:famville_app/common/theme/app_colors.dart';
import 'package:famville_app/common/theme/text_styles.dart';
import 'package:famville_app/common/widget/app_bar.dart';
import 'package:famville_app/gen/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class StripeRedirectScreen extends StatefulWidget {
  const StripeRedirectScreen({
    required this.url,
    super.key,
  });

  final String url;

  @override
  State<StripeRedirectScreen> createState() => _StripeRedirectScreenState();
}

class _StripeRedirectScreenState extends State<StripeRedirectScreen> {
  late WebViewController controller;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) {
            if (request.url.startsWith(AppConst.walletDeepLinkUrl)) {
              Navigator.of(context).pop();
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: GlobalAppBar.customTitle(
        context,
        false,
        Text(context.t.connect_to_stripe, style: TextStyles.bold(fontSize: 16)),
      ),
      body: WebViewWidget(controller: controller),
    );
  }
}
