import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../components/cached_image/cached_image.dart';
import '../../../controllers/global_controller.dart';
import '../controllers/home_controller.dart';

class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeState = ref.watch(homeControllerProvider);
    final homeController = ref.read(homeControllerProvider.notifier);
    final menuItems = ref.watch(globalControllerProvider.select((s) => s.menuItems));

    return Scaffold(
      appBar: AppBar(title: const Text('HomeView'), centerTitle: true),
      body: PageView(
        controller: homeController.pageController,
        children: menuItems
            .map(
              (e) => switch (e.key) {
                'home' => const Center(child: Text('index Page')),
                'make_same' => const Center(child: Text('make_same Page')),
                'works' => const Center(child: Text('works Page')),
                'mine' => const Center(child: Text('mine Page')),
                _ => const SizedBox(),
              },
            )
            .toList(),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: homeState.currentIndex,
        landscapeLayout: BottomNavigationBarLandscapeLayout.linear,
        elevation: 2.0,
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        showSelectedLabels: true,
        selectedFontSize: 15.sp,
        unselectedFontSize: 15.sp,
        selectedItemColor: Colors.black,
        unselectedItemColor: const Color.fromRGBO(129, 129, 129, 1),
        items: menuItems
            .map(
              (e) => BottomNavigationBarItem(
                icon: CachedImage(imageUrl: e.icon, width: 34.w),
                activeIcon: CachedImage(imageUrl: e.activeIcon, width: 34.w),
                label: e.label,
              ),
            )
            .toList(),
        onTap: homeController.onChangeIndex,
      ),
    );
  }
}
