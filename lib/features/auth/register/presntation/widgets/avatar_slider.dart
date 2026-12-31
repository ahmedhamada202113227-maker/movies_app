import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';

import '../../../../../core/utils/app_assets.dart';
import '../../../../../extensions/app_build_context_extension.dart';

class AvatarSlider extends StatelessWidget {
  const AvatarSlider({
    super.key,
    required this.loginLogoAsset,
    required this.assetsAvatarList,
  });

  final AssetGenImage loginLogoAsset;
  final List<AssetGenImage> assetsAvatarList;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.height * 0.15,
      child: CarouselSlider(
        options: CarouselOptions(
          height: context.height * 0.65,
          enlargeCenterPage: true,
          enableInfiniteScroll: true,
          autoPlay: false,
          autoPlayInterval: const Duration(seconds: 3),
          autoPlayAnimationDuration: const Duration(milliseconds: 800),
          autoPlayCurve: Curves.elasticIn,
          scrollDirection: Axis.horizontal,
          viewportFraction: 0.25,
          initialPage: 0,
          pauseAutoPlayOnTouch: true,
          pageSnapping: true,
          disableCenter: false,
          clipBehavior: Clip.none,
          scrollPhysics: const BouncingScrollPhysics(),
        ),
        items: assetsAvatarList.map((asset) {
          return asset.image(
            height: context.height * 0.25,
            width: context.width * 0.25,
          );
        }).toList(),
      ),
    );
  }
}
