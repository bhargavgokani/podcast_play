import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:podcast_play/binding/routes.dart';
import 'package:podcast_play/commons/base_string.dart';
import 'package:podcast_play/controller/home_controller.dart';

class HomeScreen extends GetView<HomePageController> {
  const HomeScreen({super.key});

  //region build
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appbar(),
      body: _body(),
    );
  }

  //endregion

  //region appbar
  PreferredSizeWidget _appbar() {
    return AppBar(
      title: Text(
        BaseString.appTitle,
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
      centerTitle: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
    );
  }

//endregion

  //region main body
  Widget _body() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
              child: CircularProgressIndicator(
            color: Colors.white,
          ));
        }
        return GridView.builder(
          itemCount: controller.podcasts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (context, index) {
            final podcast = controller.podcasts[index];
            return _podcastCard(
              title: podcast.title,
              author: podcast.author,
              imagePath: podcast.thumbnail,
              onTap: () {
                Get.toNamed(
                  Routes.podcastDetailScreen,
                  arguments: podcast,
                );
              },
            );
          },
        );
      }),
    );
  }

//endregion

  //region podcast card view
  Widget _podcastCard({
    required final String title,
    required final String author,
    required final String imagePath,
    required final VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: const Color(0xFF341881),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                author,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
//endregion
}
