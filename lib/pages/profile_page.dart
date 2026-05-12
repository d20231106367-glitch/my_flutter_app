import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Pastel colors
    const Color pastelPurple = Color(0xFFE6D9F5);
    const Color pastelPink = Color(0xFFFCC5D9);
    const Color accentPurple = Color(0xFFB896D4);
    const Color accentPink = Color(0xFFFF96C8);
    const Color deepPurple = Color(0xFF9D7DB3);
    const Color deepPink = Color(0xFFE87BA8);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              pastelPurple,
              pastelPink,
              Colors.white.withValues(alpha: 0.5),
            ],
            stops: const [0.0, 0.7, 1.0],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 32.0,
              ),
              child: _buildProfileCard(
                context,
                pastelPurple,
                pastelPink,
                accentPurple,
                accentPink,
                deepPurple,
                deepPink,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard(
    BuildContext context,
    Color pastelPurple,
    Color pastelPink,
    Color accentPurple,
    Color accentPink,
    Color deepPurple,
    Color deepPink,
  ) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          // Base shadow for depth
          BoxShadow(
            color: accentPurple.withValues(alpha: 0.15),
            blurRadius: 40,
            spreadRadius: 0,
            offset: const Offset(0, 20),
          ),
          // Mid shadow for dimension
          BoxShadow(
            color: accentPink.withValues(alpha: 0.1),
            blurRadius: 20,
            spreadRadius: -5,
            offset: const Offset(0, 10),
          ),
          // Top highlight shadow
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.8),
            blurRadius: 15,
            spreadRadius: -10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              pastelPurple.withValues(alpha: 0.25),
              Colors.white.withValues(alpha: 0.9),
            ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 48.0, horizontal: 36.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Profile Picture with enhanced shadow
              _buildProfilePicture(accentPurple, accentPink),
              const SizedBox(height: 32),

              // Full Name with elegant typography
              _buildNameSection(context, accentPurple, accentPink),
              const SizedBox(height: 28),

              // Elegant divider
              _buildDivider(accentPurple, accentPink),
              const SizedBox(height: 24),

              // Hobby tags
              _buildHobbyTags(accentPurple, accentPink),
              const SizedBox(height: 28),

              // Date of Birth and State
              _buildInfoRow(accentPink, accentPurple),
              const SizedBox(height: 32),

              // Bio/Quote with refined styling
              _buildBioCard(pastelPurple, accentPurple),
              const SizedBox(height: 36),

              // Contact Icons with animations
              _buildContactIconsRow(context, accentPink, accentPurple),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfilePicture(Color accentPurple, Color accentPink) {
    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            accentPurple.withValues(alpha: 0.9),
            accentPink.withValues(alpha: 0.9),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: accentPurple.withValues(alpha: 0.25),
            blurRadius: 25,
            spreadRadius: 4,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: accentPink.withValues(alpha: 0.14),
            blurRadius: 18,
            spreadRadius: -4,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/images/profile.jpeg',
          fit: BoxFit.cover,
          width: 150,
          height: 150,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [accentPurple, accentPink],
                ),
              ),
              child: const Center(
                child: Icon(Icons.person, size: 70, color: Colors.white),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHobbyTags(Color accentPurple, Color accentPink) {
    final hobbies = ['UI Design', 'Educational Apps', 'Coding', 'Mobile UX'];

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 10,
      runSpacing: 10,
      children: hobbies.map((label) {
        final isPrimary = label == 'UI Design' || label == 'Educational Apps';
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: isPrimary
                ? accentPink.withValues(alpha: 0.15)
                : accentPurple.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isPrimary
                  ? accentPink.withValues(alpha: 0.25)
                  : accentPurple.withValues(alpha: 0.25),
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isPrimary ? accentPink : accentPurple,
              fontWeight: FontWeight.w600,
              fontSize: 13,
              letterSpacing: 0.25,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildNameSection(
    BuildContext context,
    Color accentPurple,
    Color accentPink,
  ) {
    return Column(
      children: [
        Text(
          'Nur Sarah Zulaiqha',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
            color: accentPurple,
            fontSize: 28,
            letterSpacing: 0.5,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Binti Mohd Suhaimi Subri',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: accentPink,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }

  Widget _buildDivider(Color accentPurple, Color accentPink) {
    return Container(
      height: 3,
      width: 100,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [accentPurple, accentPink]),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: accentPurple.withValues(alpha: 0.3),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(Color accentPink, Color accentPurple) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Date of Birth
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: accentPink.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.calendar_today, color: accentPink, size: 20),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  '2 December 2001',
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        // Location
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: accentPurple.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.location_on, color: accentPurple, size: 20),
              ),
              const SizedBox(width: 10),
              Text(
                'Terengganu',
                style: TextStyle(
                  color: Colors.grey[700],
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBioCard(Color pastelPurple, Color accentPurple) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        color: pastelPurple.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: accentPurple.withValues(alpha: 0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: accentPurple.withValues(alpha: 0.08),
            blurRadius: 12,
            spreadRadius: 1,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        'Software Engineering student passionate about educational apps and UI design.',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.grey[800],
          fontSize: 15,
          fontStyle: FontStyle.italic,
          height: 1.6,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.2,
        ),
      ),
    );
  }

  Widget _buildContactIconsRow(
    BuildContext context,
    Color accentPink,
    Color accentPurple,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildContactIcon(
          icon: Icons.email,
          color: accentPink,
          label: 'Email',
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('📧 Email tapped'),
                duration: Duration(seconds: 1),
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
        ),
        const SizedBox(width: 32),
        _buildContactIcon(
          icon: Icons.phone,
          color: accentPurple,
          label: 'Phone',
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('📱 Phone tapped'),
                duration: Duration(seconds: 1),
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
        ),
        const SizedBox(width: 32),
        _buildContactIcon(
          icon: Icons.camera_alt,
          color: accentPink,
          label: 'Instagram',
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('📷 Instagram tapped'),
                duration: Duration(seconds: 1),
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildContactIcon({
    required IconData icon,
    required Color color,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Tooltip(
        message: label,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withValues(alpha: 0.15),
            border: Border.all(color: color.withValues(alpha: 0.4), width: 2),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.2),
                blurRadius: 12,
                spreadRadius: 0,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(icon, color: color, size: 30),
        ),
      ),
    );
  }
}
