import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:podcast_play/commons/base_colors.dart';

import 'binding/routes.dart';
import 'controller/player_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(PlayerController(), permanent: true);
  runApp(const PodcastPlayApp());
}

class PodcastPlayApp extends StatelessWidget {
  const PodcastPlayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Podcast Play',
      debugShowCheckedModeBanner: false,
      // 🌙 Light Theme
      theme: ThemeData(
        brightness: Brightness.light,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: BaseColor.primaryColor,
        ),
        scaffoldBackgroundColor: const Color(0xFF5E58A5),
      ),
      // 🌑 Dark Theme (matches Figma UI)
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: BaseColor.primaryColor,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF232459),
      ),
      themeMode: ThemeMode.dark,
      // 🚀 Initial Screen
      initialRoute: Routes.homeScreen,
      getPages: Routes.pages,
    );
  }
}
