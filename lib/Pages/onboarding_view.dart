import 'package:material_ui/material_ui.dart';
import '../core/constants/app_colors.dart';
import 'login_view.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  PageController controller = PageController();
  int currentPage = 0;

  final Color mainColor = AppColors.primary;

  // Onboarding content
  final List<String> titles = [
    'Discover Local Services',
    'Connect with Peers',
    'Fair Verified Rates',
  ];

  final List<String> descriptions = [
    'Find tutors, movers, cleaners, and helpers in your campus and neighborhood.',
    'Connect with trusted local residents and service providers available nearby.',
    'Enjoy transparent pricing and verified reviews from our community members.',
  ];

  final List<IconData> icons = [
    Icons.search_rounded,
    Icons.people_alt_outlined,
    Icons.verified_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ONBOARDING PAGES
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: titles.length,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(30),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 156,
                          height: 156,
                          margin: const EdgeInsets.only(bottom: 34),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEAF3ED),
                            borderRadius: BorderRadius.circular(42),
                          ),
                          child: Icon(icons[index], size: 72, color: mainColor),
                        ),
                        Text(
                          titles[index],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: mainColor,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          descriptions[index],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 15,
                            height: 1.5,
                            color: Color(0xFF68736B),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // PAGE INDICATORS
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (index) {
                return Container(
                  margin: const EdgeInsets.all(4),
                  width: currentPage == index ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color:
                        currentPage == index ? mainColor : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(5),
                  ),
                );
              }),
            ),

            const SizedBox(height: 25),

            // NAVIGATION BUTTONS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Row(
                children: [
                  // SKIP BUTTON
                  if (currentPage < 2)
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginView(),
                          ),
                        );
                      },
                      child: const Text('Skip'),
                    ),

                  const Spacer(),

                  // NEXT / GET STARTED BUTTON
                  ElevatedButton(
                    onPressed: () {
                      if (currentPage < 2) {
                        controller.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginView(),
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: mainColor,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(
                      currentPage == 2 ? 'Get Started' : 'Next',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
