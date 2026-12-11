import 'package:material_ui/material_ui.dart';
import 'onboarding_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();

    // Go to onboarding after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const OnboardingView(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // APP ICON
            const Icon(
              Icons.connect_without_contact,
              size: 120,
              color: Color.fromARGB(255, 22, 83, 46),
            ),

            const SizedBox(height: 24),

            // APP NAME
            const Text(
              'SkillLink',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 22, 83, 46),
              ),
            ),

            const SizedBox(height: 8),

            // APP DESCRIPTION
            Text(
              'Kathmandu Peer-to-Peer Marketplace',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
