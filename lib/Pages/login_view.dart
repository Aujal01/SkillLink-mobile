import 'package:material_ui/material_ui.dart';
import 'signup_view.dart';
import 'dashboard_view.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  // Variables
  bool showPassword = false;
  bool isServiceProvider = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // LOGO
                Image.asset(
                  'assets/images/skilllink_logo.png',
                  height: 70,
                ),

                const SizedBox(height: 10),

                // APP NAME
                const Text(
                  'SkillLink',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 22, 83, 46),
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  'Kathmandu Peer-to-Peer Marketplace',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 30),

                const Text(
                  'Sign in to continue',
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 25),

                // EMAIL FIELD
                const TextField(
                  decoration: InputDecoration(
                    labelText: 'Email Address',
                    prefixIcon: Icon(Icons.email_outlined),
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 15),

                // PASSWORD FIELD
                TextField(
                  obscureText: !showPassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(
                        showPassword ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          showPassword = !showPassword;
                        });
                      },
                    ),
                    border: const OutlineInputBorder(),
                  ),
                ),

                // FORGOT PASSWORD
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text('Forgot Password?'),
                  ),
                ),

                const SizedBox(height: 15),

                // SELECT USER ROLE
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'I am a',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          // FIND SERVICE
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  isServiceProvider = false;
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isServiceProvider
                                    ? Colors.white
                                    : const Color.fromARGB(255, 22, 83, 46),
                                foregroundColor: isServiceProvider
                                    ? const Color.fromARGB(255, 22, 83, 46)
                                    : Colors.white,
                              ),
                              child: const Text('Find a Service'),
                            ),
                          ),

                          const SizedBox(width: 10),

                          // OFFER SERVICE
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  isServiceProvider = true;
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isServiceProvider
                                    ? const Color.fromARGB(255, 22, 83, 46)
                                    : Colors.white,
                                foregroundColor: isServiceProvider
                                    ? Colors.white
                                    : const Color.fromARGB(255, 22, 83, 46),
                              ),
                              child: const Text('Offer a Service'),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // SELECTED ROLE
                      Text(
                        isServiceProvider
                            ? 'Logging in as Service Provider'
                            : 'Logging in as Resident / Requester',
                        style: const TextStyle(
                          color: Color.fromARGB(255, 22, 83, 46),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // SIGN IN BUTTON
                SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DashboardView(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 22, 83, 46),
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Sign In'),
                  ),
                ),

                const SizedBox(height: 15),

                // GOOGLE BUTTON
                SizedBox(
                  height: 50,
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.g_mobiledata, size: 28),
                    label: const Text('Continue with Google'),
                  ),
                ),

                const SizedBox(height: 20),

                // SIGN UP NAVIGATION
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account?"),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignupView(),
                          ),
                        );
                      },
                      child: const Text(
                        'Sign Up',
                        style: TextStyle(
                          color: Color.fromARGB(255, 22, 83, 46),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
