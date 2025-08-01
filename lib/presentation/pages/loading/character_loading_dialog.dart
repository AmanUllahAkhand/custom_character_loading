import 'dart:async';

import 'package:flutter/material.dart';

import '../../design/design_assets.dart';
import '../../design/design_image.dart';


class CharacterLoadingDialog extends StatefulWidget {
  const CharacterLoadingDialog({super.key});

  @override
  State<CharacterLoadingDialog> createState() => _CharacterLoadingDialogState();
}

class _CharacterLoadingDialogState extends State<CharacterLoadingDialog> {
  final characters = [
    "assets/icon/facebook.png",
    "assets/icon/instagram.png",
    "assets/icon/linkedin.png",
    "assets/icon/telegram.png",
  ];

  final characterIndexNotifier = ValueNotifier(0);
  Timer? timer;

  @override
  void initState() {
    timer = Timer.periodic(const Duration(milliseconds: 1000), (_) {
      if (characterIndexNotifier.value == characters.length - 1) {
        characterIndexNotifier.value = 0;
      } else {
        characterIndexNotifier.value += 1;
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ValueListenableBuilder(
              valueListenable: characterIndexNotifier,
              builder: (context, index, child) {
                return AnimatedSwitcher(
                  switchInCurve: Curves.ease,
                  duration: const Duration(milliseconds: 300),
                  // remove / disable reverse transition
                  reverseDuration: const Duration(milliseconds: 0),
                  transitionBuilder: (child, animation) {
                    return RotationTransition(
                      turns: animation,
                      child: child,
                    );
                  },
                  child: DesignImage(
                    key: ObjectKey(characters[index]),
                    PngAssets(characters[index]),
                    width: 96,
                    height: 96,
                    loadingWidget: const SizedBox(),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            Text(
              "Loading...",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            )

          ],
        ),
      ),
    );
  }
}
