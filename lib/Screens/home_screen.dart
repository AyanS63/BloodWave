import 'package:bloodwave/Screens/donate_blood.dart';
import 'package:bloodwave/Screens/donation_history.dart';
import 'package:bloodwave/Screens/faq_screen.dart';
import 'package:bloodwave/Screens/feedback.dart';
import 'package:bloodwave/Screens/request_blood.dart';
import 'package:bloodwave/Screens/requests.dart';
import 'package:bloodwave/Screens/our_aim.dart';
import 'package:bloodwave/Screens/user_profile.dart' as user_profile;
import 'package:bloodwave/auth/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final String name;
  const HomeScreen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "Home",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            shadows: [
              Shadow(
                offset: Offset(1.5, 1.5),
                blurRadius: 3,
                color: Colors.black26,
              ),
            ],
          ),
        ),
      ),

      // Drawer
      drawer: Drawer(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 32),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFB2EBF2), Color(0xFFC8E6C9)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Color(0xFF64B5F6),
                    child: Icon(Icons.person, color: Colors.black, size: 40),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "BloodWave Member",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            buildDrawerItem(
              icon: Icons.person_outline,
              text: "Your Profile",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => user_profile.ProfileScreen(name: name),
                ),
              ),
            ),
            buildDrawerItem(
              icon: Icons.feedback_outlined,
              text: "Help Us Improve",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FeedbackScreen()),
              ),
            ),
            buildDrawerItem(
              icon: Icons.lightbulb_rounded,
              text: "Our Aim",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const OurAimScreen()),
              ),
            ),
            const Spacer(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                "Logout",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.red,
                ),
              ),
              onTap: () async {
                Navigator.pop(context);
                await FirebaseAuth.instance.signOut();
                if (!context.mounted) return;
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              },
            ),
            const Divider(height: 1),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text(
                "v1.0 • BloodWave",
                style: TextStyle(fontSize: 12, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),

      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFB2EBF2), Color(0xFFC8E6C9)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Static Wave Layers
          ClipPath(
            clipper: StaticWaveClipper(),
            child: Container(
              height: 240,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFD32F2F), Color(0xFFFF5252)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),

          // Greeting
          Positioned(
            top: 100,
            left: 20,
            child: Text(
              "Hi, ${name.trim().split(' ').first} 👋",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [
                  Shadow(
                    offset: Offset(1, 1),
                    blurRadius: 3,
                    color: Colors.black26,
                  ),
                ],
              ),
            ),
          ),

          // Cards Grid
          Padding(
            padding: const EdgeInsets.only(top: 180, left: 16, right: 16),
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.95,
              children: [
                buildCard(
                  context,
                  icon: Icons.bloodtype,
                  label: "Request Blood",
                  subtitle: "Find donors fast",
                  color: Colors.red.shade700,
                  destination: const RequestBlood(),
                ),
                buildCard(
                  context,
                  icon: Icons.volunteer_activism,
                  label: "Donate Blood",
                  subtitle: "Save lives today",
                  color: Colors.red.shade600,
                  destination: const DonateBlood(),
                ),
                buildCard(
                  context,
                  icon: Icons.list_alt,
                  label: "My Requests",
                  subtitle: "Track your needs",
                  color: Colors.blue.shade600,
                  destination: const RequestsScreen(),
                ),
                buildCard(
                  context,
                  icon: Icons.history,
                  label: "Donation History",
                  subtitle: "Your past donations",
                  color: Colors.orange.shade700,
                  destination: const IncomingDonorScreen(),
                ),
                buildCard(
                  context,
                  icon: Icons.question_answer,
                  label: "Learn & FAQ's",
                  subtitle: "Get answers quick",
                  color: Colors.deepPurple.shade600,
                  destination: const FAQScreen(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDrawerItem({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey[800]),
      title: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      onTap: onTap,
    );
  }

  Widget buildCard(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String subtitle,
    required Color color,
    required Widget destination,
  }) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => destination),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(2, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: color.withOpacity(0.12),
              child: Icon(icon, size: 30, color: color),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 🌊 Static Waves (No Animation)
class StaticWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 80);

    var firstCP = Offset(size.width / 4, size.height - 40);
    var firstEP = Offset(size.width / 2, size.height - 90);
    path.quadraticBezierTo(firstCP.dx, firstCP.dy, firstEP.dx, firstEP.dy);

    var secondCP = Offset(size.width * 0.75, size.height - 130);
    var secondEP = Offset(size.width, size.height - 90);
    path.quadraticBezierTo(secondCP.dx, secondCP.dy, secondEP.dx, secondEP.dy);

    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(StaticWaveClipper oldClipper) => false;
}
