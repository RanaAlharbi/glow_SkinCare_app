import 'package:flutter/material.dart';
import 'package:glow_app/app_colors.dart';
import 'package:glow_app/feature_authentication/screen/sign_in_screen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class GlowInsightsScreen extends StatefulWidget {
  const GlowInsightsScreen({super.key});

  @override
  State<GlowInsightsScreen> createState() => _GlowInsightsScreenState();
}

class _GlowInsightsScreenState extends State<GlowInsightsScreen> {
  PageController controller = PageController();
  int currentIndex = 0;

  //List for each page view
  List<Map<String, String>> items = [
    {
      "image": "assets/images/glow_insights1.png",
      "title": "Your Personal Beauty Store",
      "description":
          "Dive into a world of curated skincare! Discover products handpicked just for you.",
    },
    {
      "image": "assets/images/glow_insights2.png",
      "title": "Tell Us About Your Skin",
      "description":
          "Every skin tells a tale. Share your skin type and concerns, and let us craft personalized recommendations just for you.",
    },
    {
      "image": "assets/images/produts (1).png",
      "title": "Find Your Perfect Match",
      "description":
          "Explore our expert-curated selections based on your unique needs.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: controller,
        itemCount: items.length,
        onPageChanged: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        itemBuilder: (context, index) {
          return Stack(
            fit: StackFit.expand,
            children: [
              Container(color: AppColors.primary),

              Align(
                alignment: Alignment.bottomCenter,
                child: Image.asset(
                  items[index]["image"]!, // images in the list
                  fit: BoxFit.cover,
                  height: 500, // image hight half of the page
                  width: double.infinity,
                ),
              ),

              // logo- title - descriptions
              Column(
                children: [
                  const SizedBox(height: 50),
                  //logo
                  Image.asset('assets/images/logo.png', height: 100),
                  const SizedBox(height: 20),
                  // title- description
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        Text(
                          items[index]["title"]!,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(color: AppColors.lightCream),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        Text(
                          items[index]["description"]!,
                          style: Theme.of(context).textTheme.bodySmall,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Skip
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: AppColors.lightCream,
                        ),
                        child: TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SignInScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            "Skip",
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400, color: AppColors.primary),
                          ),
                        ),
                      ),

                      // Page Indicator-package
                      SmoothPageIndicator(
                        controller: controller,
                        count: items.length,
                        effect: const ScaleEffect(
                          dotColor: AppColors.lightCream,
                          activeDotColor: AppColors.warmBrown,
                        ),
                        onDotClicked: (index) {
                          controller.jumpToPage(
                            index,
                          ); // when click move to the next page
                        },
                      ),

                      // Next Button
                      ElevatedButton(
                        onPressed: () {
                          if (currentIndex == items.length - 1) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SignInScreen(),
                              ),
                            );
                          } else {
                            controller.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                        child: const Icon(
                          Icons.arrow_forward,
                          color: AppColors.warmBrown,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
