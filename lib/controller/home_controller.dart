import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../model/podcast_model.dart';

class HomePageController extends GetxController {
  final RxList<PodcastModel> podcasts = <PodcastModel>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadPodcasts();
  }

  Future<void> loadPodcasts() async {
    try {
      isLoading.value = true;
      await Future.delayed(Duration(seconds: 2));
      final String response =
          await rootBundle.loadString('assets/data/podcasts.json');
      final List decoded = json.decode(response);

      podcasts.value = decoded.map((e) => PodcastModel.fromJson(e)).toList();
    } catch (e) {
      print('Error loading podcasts: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
