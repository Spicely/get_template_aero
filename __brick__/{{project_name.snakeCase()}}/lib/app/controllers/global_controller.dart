import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/menu_item_model/menu_item_model.dart';

/////////////////////////////////////////////////////////////////////////
///
/// All rights reserved.
///
/// author: Spicely
///
/// Summary: 全局控制器
///
/// Date: 2024年12月09日 22:45:19 Monday
///
//////////////////////////////////////////////////////////////////////////

class GlobalState {
  final List<MenuItemModel> menuItems;

  const GlobalState({this.menuItems = const []});

  GlobalState copyWith({List<MenuItemModel>? menuItems}) {
    return GlobalState(menuItems: menuItems ?? this.menuItems);
  }
}

class GlobalController extends Notifier<GlobalState> {
  @override
  GlobalState build() => const GlobalState();

  Future<void> fetchMenuItems() async {
    // 模拟网络请求
    await Future.delayed(const Duration(milliseconds: 300));
    state = state.copyWith(
      menuItems: [
        MenuItemModel(label: '首页', key: 'home', icon: 'https://aivideoname2.oss-cn-hangzhou.aliyuncs.com/tabs/ai_camera/home.png', activeIcon: 'https://aivideoname2.oss-cn-hangzhou.aliyuncs.com/tabs/ai_camera/home_s.png'),
        MenuItemModel(label: '做同款', key: 'make_same', icon: 'https://aivideoname2.oss-cn-hangzhou.aliyuncs.com/tabs/ai_camera/tk.png', activeIcon: 'https://aivideoname2.oss-cn-hangzhou.aliyuncs.com/tabs/ai_camera/tk_s.png'),
        MenuItemModel(label: '作品', key: 'works', icon: 'https://aivideoname2.oss-cn-hangzhou.aliyuncs.com/tabs/ai_camera/work.png', activeIcon: 'https://aivideoname2.oss-cn-hangzhou.aliyuncs.com/tabs/ai_camera/work_s.png'),
        MenuItemModel(label: '我的', key: 'mine', icon: 'https://aivideoname2.oss-cn-hangzhou.aliyuncs.com/tabs/ai_camera/mine.png', activeIcon: 'https://aivideoname2.oss-cn-hangzhou.aliyuncs.com/tabs/ai_camera/mine_s.png'),
      ],
    );
  }
}

final globalControllerProvider = NotifierProvider<GlobalController, GlobalState>(GlobalController.new);
