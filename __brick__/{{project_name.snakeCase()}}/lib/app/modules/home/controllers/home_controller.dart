import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeState {
  final int currentIndex;

  const HomeState({this.currentIndex = 0});

  HomeState copyWith({int? currentIndex}) {
    return HomeState(currentIndex: currentIndex ?? this.currentIndex);
  }
}

class HomeController extends Notifier<HomeState> {
  late PageController pageController;

  @override
  HomeState build() {
    pageController = PageController(initialPage: 0);
    ref.onDispose(pageController.dispose);
    return const HomeState();
  }

  void onChangeIndex(int index) {
    state = state.copyWith(currentIndex: index);
    pageController.jumpToPage(index);
  }
}

final homeControllerProvider = NotifierProvider.autoDispose<HomeController, HomeState>(HomeController.new);
