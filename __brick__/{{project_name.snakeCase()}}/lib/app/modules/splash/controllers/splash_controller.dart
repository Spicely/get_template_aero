import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bugly/flutter_bugly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

import '../../../../gen/assets.gen.dart';
import '../../../components/dialog/privacy_dialog/privacy_dialog.dart';
import '../../../controllers/global_controller.dart';
import '../../../data/utils/utils.dart';
import '../../../routes/app_router.dart';

class SplashController extends Notifier<void> {
  static const String _privacyDialogTag = 'privacy_dialog';

  AssetGenImage splash = Assets.images.splash;
  bool _initialized = false;

  @override
  void build() {}

  void onReady() {
    if (_initialized) return;
    _initialized = true;

    if (utils.db.config.isAgreement) {
      onAgree();
    } else {
      SmartDialog.show(
        tag: _privacyDialogTag,
        useSystem: true,
        clickMaskDismiss: false,
        backType: SmartBackType.block,
        builder: (_) => PrivacyDialog(
          privacyUrl: 'https://www.google.com',
          userAgreementUrl: 'https://www.google.com',
          onAgree: () async {
            await SmartDialog.dismiss(tag: _privacyDialogTag);
            await onAgree();
          },
        ),
      );
    }
  }

  Future<void> onAgree() async {
    FlutterBugly.init(
      androidAppId: utils.config.sdkConfig.buglyAndroidAppId,
      iOSAppId: utils.config.sdkConfig.buglyIosAppId,
    );
    await ref.read(globalControllerProvider.notifier).fetchMenuItems();
    if (!ref.mounted) return;

    final context = rootNavigatorKey.currentContext;
    if (context != null && context.mounted) {
      final menuItems = ref.read(globalControllerProvider).menuItems;
      await Future.wait(
        menuItems.expand(
          (item) => [
            precacheImage(CachedNetworkImageProvider(item.icon), context),
            precacheImage(CachedNetworkImageProvider(item.activeIcon), context),
          ],
        ),
      );
    }
    if (!ref.mounted) return;

    utils.db.config.isAgreement = true;
    AppRouter.router.go(Routes.HOME);
  }
}

final splashControllerProvider = NotifierProvider.autoDispose<SplashController, void>(SplashController.new);
