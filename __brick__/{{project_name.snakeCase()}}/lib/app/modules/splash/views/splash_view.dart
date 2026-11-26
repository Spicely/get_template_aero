import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/splash_controller.dart';

/////////////////////////////////////////////////////////////////////////
///
/// All rights reserved.
///
/// author: Spicely
///
/// Summary: 启动页面
///
/// Date: 2024年11月30日 02:05:05 Saturday
///
//////////////////////////////////////////////////////////////////////////

class SplashView extends ConsumerStatefulWidget {
  const SplashView({super.key});

  @override
  ConsumerState<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends ConsumerState<SplashView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(splashControllerProvider.notifier).onReady();
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(splashControllerProvider);
    final controller = ref.read(splashControllerProvider.notifier);
    return Scaffold(
      body: controller.splash.image(fit: BoxFit.cover, width: double.infinity, height: double.infinity),
    );
  }
}
