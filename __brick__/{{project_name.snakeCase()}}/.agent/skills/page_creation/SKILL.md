---
name: Page Creation (Riverpod + GoRouter)
description: 使用 Riverpod 3.x 与 GoRouter 在项目中创建新页面的标准流程。涵盖目录结构、Notifier/Provider 定义、路由注册以及导航封装。当用户要求创建新页面/模块时必须遵循此 skill。
---

# 页面创建规范（Riverpod 3.x + GoRouter）

本项目采用 **Riverpod 3.x（手写 `Notifier` / `NotifierProvider`，无代码生成）+ GoRouter** 架构。**每次创建新页面都必须严格遵循以下流程。**

---

## 1. 目录与路由位置

- 模块根目录：`lib/app/modules/`
- 路由文件：`lib/app/routes/app_router.dart` 和 `lib/app/routes/app_routes.dart`
- 导航混入：`lib/app/data/mixins/router_mixin.dart`

**示例** — 创建一个名为 `setting` 的页面，文件结构如下（不再使用 `bindings/` 目录）：

```
lib/app/modules/setting/
├── controllers/
│   └── setting_controller.dart   # 状态与业务逻辑，继承 Notifier<SettingState>
└── views/
    └── setting_view.dart         # UI 视图，继承 ConsumerWidget / ConsumerStatefulWidget
```

---

## 2. 创建步骤

### 2.1 定义路由常量（`lib/app/routes/app_routes.dart`）

添加路由常量，并**补充中文注释**说明页面用途：

```dart
abstract class Routes {
  // ...已有路由...

  /// 设置页
  static const SETTING = _Paths.SETTING;
}

abstract class _Paths {
  // ...已有路径...
  static const SETTING = '/setting';
}
```

### 2.2 注册路由（`lib/app/routes/app_router.dart`）

在 `AppRouter.router` 的 `routes` 中追加 `GoRoute`：

```dart
GoRoute(
  path: _Paths.SETTING,
  name: Routes.SETTING,
  builder: (context, state) => const SettingView(),
),
```

若页面需要传参，通过 `state.uri.queryParameters` 或 `state.extra` 读取，并在 `SettingView` 构造函数中显式声明参数。

### 2.3 在 `RouterMixin` 中添加导航方法

打开 `lib/app/data/mixins/router_mixin.dart`，在 mixin 内添加对应的**具名导航方法**：

```dart
/// 跳转到设置
void toSetting() {
  AppRouter.router.pushNamed(Routes.SETTING);
}
```

**规则：**
- 每个页面对应一个独立的具名方法，不得使用通用字符串匹配
- 如需传参使用 `queryParameters: {}` 或 `extra`，保持语义清晰
- 导航逻辑必须集中在 `RouterMixin`，UI 层直接绑定方法引用（如 `onTap: controller.toSetting`）

### 2.4 编写 Controller（`setting_controller.dart`）

遵循 Riverpod 3.x 规范，使用不可变 `State` 类 + `Notifier<T>` + `NotifierProvider.autoDispose`：

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingState {
  final bool isLoading;

  const SettingState({this.isLoading = false});

  SettingState copyWith({bool? isLoading}) {
    return SettingState(isLoading: isLoading ?? this.isLoading);
  }
}

class SettingController extends Notifier<SettingState> {
  @override
  SettingState build() {
    // 可在此初始化资源，并使用 ref.onDispose(() { ... }) 释放资源
    return const SettingState();
  }

  Future<void> loadData() async {
    // 异步操作完成后必须校验 ref.mounted 再更新 state
    if (!ref.mounted) return;
  }
}

final settingControllerProvider =
    NotifierProvider.autoDispose<SettingController, SettingState>(
  SettingController.new,
);
```

- 若页面需要接收外部参数，定义 Dart 3 Record 类型并在构造函数中接收参数，保持 `build()` 无参，并使用 `NotifierProvider.autoDispose.family`（参考 `BrowserController`）。

### 2.5 编写 View（`setting_view.dart`）

遵循项目 UI 规范（参考 Coding Standards skill）：

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../components/page_init/page_init.dart';
import '../controllers/setting_controller.dart';

class SettingView extends ConsumerWidget {
  const SettingView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(settingControllerProvider);
    final controller = ref.read(settingControllerProvider.notifier);

    return PageInit(          // ✅ 顶层页面必须用 PageInit 包裹
      child: Scaffold(
        appBar: AppBar(title: const Text('设置')),
        body: Center(child: Text('设置页 ${state.isLoading}')),
      ),
    );
  }
}
```

**注意：**
- 若需要在首帧渲染后触发一次性初始化（如请求接口或弹窗），请使用 `ConsumerStatefulWidget` 并在 `initState` 中通过 `WidgetsBinding.instance.addPostFrameCallback` 调用（参考 `SplashView`）。
- `PageInit` 处理返回拦截、键盘收起等通用逻辑，所有顶层路由页面必须使用。

---

## 3. 嵌套子视图（非路由页面）

对于 Tab 页、子页面等**不需要独立路由**的视图，创建在父模块 `views/` 目录下，无需注册路由：

```
lib/app/modules/home/views/
├── home_view.dart               # 主路由视图
├── home/
│   ├── index_view.dart          # Tab 子视图（ConsumerWidget）
│   └── index_controller.dart    # 子视图状态控制器（NotifierProvider.autoDispose）
└── same/
    └── same_view.dart           # 另一个 Tab 子视图
```

---

## 4. 注意事项

- **不要**在 View 中直接调用 `AppRouter.router.pushNamed()`，所有导航统一走 `RouterMixin`
- **不要**在 View 中写路由跳转条件判断逻辑
- 弹窗、Toast 与 Loading 统一使用 `SmartDialog`（`flutter_smart_dialog`）
- 页面名称使用 `snake_case`（如 `buy_membership`），class 名使用 `PascalCase`
