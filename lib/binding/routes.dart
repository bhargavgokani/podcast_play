import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:podcast_play/view/home_screen.dart';
import 'package:podcast_play/view/player_screen.dart';
import 'package:podcast_play/view/podcast_detail_screen.dart';

import 'bindings.dart';

class Routes {
  static const homeScreen = "/homeScreen";
  static const podcastDetailScreen = "/podcastDetailScreen";
  static const playerScreen = "/playerScreen";

  static List<GetPage> get pages {
    List<GetPage> list = [];
    list.add(
      _buildRoute(
        name: homeScreen,
        widget: const HomeScreen(),
        bindings: HomePageBinding(),
      ),
    );

    list.add(
      _buildRoute(
        name: podcastDetailScreen,
        widget: PodcastDetailScreen(),
      ),
    );

    list.add(
      _buildRoute(
        name: playerScreen,
        widget: const PlayerScreen(),
      ),
    );

    return list;
  }

  static GetPage _buildRoute({
    required String name,
    required Widget widget,
    Bindings? bindings,
  }) {
    return GetPage(
      name: name,
      page: () => widget,
      binding: bindings,
    );
  }
}
