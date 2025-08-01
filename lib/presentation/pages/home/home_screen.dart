import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../loading/character_loading_dialog.dart';
import '../../design/design_assets.dart';
import '../../design/design_image.dart';
import '../social_media/social_media_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const HomeUI();
  }
}

class HomeUI extends StatefulWidget {
  const HomeUI({super.key});

  @override
  State<HomeUI> createState() => _HomeUIState();
}

class _HomeUIState extends State<HomeUI> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 7), () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const SocialMediaScreen()),
        );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold (
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      body: Column(
        children: [
          Padding(padding: const EdgeInsets.symmetric(horizontal: 32),
            child: DesignImage(
              PngAssets(
                "assets/image/Social Media1.png",
              ),
            ),
            ),
          const SizedBox(height: 32),
          Text(
            "Custom Loading Animation Dialog",
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          CharacterLoadingDialog(),
        ],
      ),

    );
  }
}
