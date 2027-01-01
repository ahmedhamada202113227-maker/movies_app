import 'package:flutter/material.dart';

import '../core/utils/app_assets.dart';
import '../extensions/app_build_context_extension.dart';

class CustomAvatarSlider extends StatefulWidget {
  const CustomAvatarSlider({
    super.key,
    required this.selectedAvatarIndex,
    required this.assetsAvatarList,
    required this.onAvatarSelected,
  });

  final int selectedAvatarIndex;
  final ValueChanged<int> onAvatarSelected;
  final List<AssetGenImage> assetsAvatarList;

  @override
  State<CustomAvatarSlider> createState() => _CustomAvatarSliderState();
}

class _CustomAvatarSliderState extends State<CustomAvatarSlider> {
  late int avatarIndex;
  @override
  void initState() {
    avatarIndex = widget.selectedAvatarIndex;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.height * 0.11,
      child: ListView(
        scrollDirection: .horizontal,
        children: List.generate(widget.assetsAvatarList.length, (index) {
          final isSelected = index == widget.selectedAvatarIndex;
          return GestureDetector(
            onTap: () {
              widget.onAvatarSelected(index);
            },
            child: Container(
              width: context.width * 0.25,
              height: context.height * 0.25,
              margin: const EdgeInsets.symmetric(horizontal: 6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? context.colorScheme.primary
                      : Colors.transparent,
                  width: 3,
                ),
              ),
              child: ClipOval(
                child: Image.asset(
                  widget.assetsAvatarList[index].path,
                  fit: .cover,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
