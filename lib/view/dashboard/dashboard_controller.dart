import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:poetistic/data/mock_data.dart';
import 'package:poetistic/models/mock_models.dart';

class DashboardController extends GetxController {
  final currentIndex = 0.obs;
  final pageController = PageController(viewportFraction: 0.82);

  final List<Poet> poets = MockData.poets;
  final List<Poetry> topPoetry = MockData.topPoetry;
  final List<MoodCategory> moods = MockData.moods;
  final List<GenreCategory> genres = MockData.genres;
  final AudioTrack audio = MockData.audio;
  final List<ShopItem> shopItems = MockData.shopItems;

  void setIndex(int i) => currentIndex.value = i;

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
