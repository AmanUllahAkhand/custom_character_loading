import 'package:flutter/material.dart';
import '../../design/design_assets.dart';
import '../../design/design_image.dart';

class SocialMediaScreen extends StatelessWidget {
  const SocialMediaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Social Media')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🧩 Top Row: Headline + Image
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Headline on the left
                Expanded(
                  flex: 3,
                  child: const Text(
                    "The Power of Social Media",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // Image on the right
                SizedBox(
                  height: 80,
                  width: 80,
                  child: DesignImage(
                    PngAssets("assets/image/Social Media.png"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 📰 Article below the row
            const Expanded(
              child: SingleChildScrollView(
                child: Text(
                  "Social media has revolutionized the way people connect, share, and communicate. "
                      "From staying in touch with friends to building global businesses, platforms like Facebook, "
                      "Instagram, and Twitter have become powerful tools. They shape opinions, spark movements, "
                      "and offer a platform for voices across the world.\n\n"
                      "However, with great power comes great responsibility. Users must be aware of privacy concerns, "
                      "mental health impacts, and misinformation. Embracing social media wisely can empower individuals "
                      "and communities for a better digital future.",
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
