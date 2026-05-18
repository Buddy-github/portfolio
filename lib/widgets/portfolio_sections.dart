import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'glassmorphism_card.dart';

class PortfolioSections extends StatelessWidget {
  const PortfolioSections({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        AboutSection(),
        SkillsSection(),
        ProjectsSection(),
        ContactSection(),
      ],
    );
  }
}

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width < 900 ? 20 : 100,
        vertical: 60,
      ),
      child: Column(
        children: [
          Text(
                'About Me',
                style: GoogleFonts.poppins(
                  fontSize: MediaQuery.of(context).size.width < 600 ? 32 : 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              )
              .animate()
              .fadeIn(duration: 1000.ms)
              .slideY(
                begin: -0.2,
                end: 0,
                duration: 200.ms,
                curve: Curves.easeOut,
              ),

          const SizedBox(height: 50),

          LayoutBuilder(
            builder: (context, constraints) {
              Widget firstCard =
                  GlassmorphismCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Flutter Full Stack Developer',
                              style: GoogleFonts.poppins(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),

                            const SizedBox(height: 20),

                            Text(
                              'I am a Flutter Developer with 3+ years of experience building scalable, high-performance mobile applications for Android and iOS. I specialize in business solutions including POS systems, inventory management, e-commerce platforms, and custom enterprise applications.\n\nMy expertise includes Flutter UI development, Firebase integration, REST APIs, authentication systems, local databases, barcode scanning, and responsive application architecture.',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                color: Colors.white.withOpacity(0.8),
                                height: 1.7,
                              ),
                            ),
                          ],
                        ),
                      )
                      .animate()
                      .fadeIn(duration: 900.ms)
                      .slideX(
                        begin: -0.3,
                        end: 0,
                        duration: 1000.ms,
                        curve: Curves.easeOutCubic,
                      );

              Widget secondCard =
                  GlassmorphismCard(
                        child: Column(
                          children: [
                            _buildStatItem('3+', 'Years Experience'),
                            _buildStatItem('10+', 'Projects Built'),
                            _buildStatItem('5+', 'Business Solutions'),
                          ],
                        ),
                      )
                      .animate()
                      .fadeIn(duration: 900.ms)
                      .slideX(
                        begin: 0.3,
                        end: 0,
                        duration: 1000.ms,
                        curve: Curves.easeOutCubic,
                      );

              if (constraints.maxWidth < 900) {
                return Column(
                  children: [firstCard, const SizedBox(height: 30), secondCard],
                );
              }

              return Row(
                children: [
                  Expanded(child: firstCard),
                  const SizedBox(width: 50),
                  Expanded(child: secondCard),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String number, String label) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            number,
            style: GoogleFonts.poppins(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.white.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
}

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width < 900 ? 20 : 100,
        vertical: 60,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          //BACKGROUND OF SKILLS & TECHNOLOGIES
          colors: [
            const Color.fromARGB(255, 37, 36, 36),
            const Color.fromARGB(221, 0, 0, 0).withOpacity(0.3),
          ],
        ),
      ),
      child: Column(
        children: [
          Text(
            'Skills & Technologies',
            style: GoogleFonts.poppins(
              fontSize: MediaQuery.of(context).size.width < 600 ? 32 : 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ).animate().fadeIn(duration: 1000.ms).slideY(duration: 800.ms),

          const SizedBox(height: 50),

          Wrap(
            spacing: 15,
            runSpacing: 20,
            children: [
              SkillCard(
                skill: 'Flutter Development',
                level: 'Expert',
                icon: Icons.phone_android,
                color: Colors.blue,
              ),

              SkillCard(
                skill: 'Firebase',
                level: 'Advanced',
                icon: Icons.local_fire_department,
                color: Colors.orange,
              ),

              SkillCard(
                skill: 'REST API Integration',
                level: 'Expert',
                icon: Icons.api,
                color: Colors.green,
              ),

              SkillCard(
                skill: 'SQLite & Databases',
                level: 'Advanced',
                icon: Icons.storage,
                color: Colors.red,
              ),

              SkillCard(
                skill: 'State Management',
                level: 'Advanced',
                icon: Icons.settings,
                color: Colors.purple,
              ),

              SkillCard(
                skill: 'UI/UX Design',
                level: 'Advanced',
                icon: Icons.design_services,
                color: Colors.cyan,
              ).animate().fadeIn(duration: 800.ms, delay: 700.ms).scale(),
            ],
          ),
        ],
      ),
    );
  }
}

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width < 900 ? 20 : 100,
        vertical: 60,
      ),
      child: Column(
        children: [
          Text(
            'Featured Projects',
            style: GoogleFonts.poppins(
              fontSize: MediaQuery.of(context).size.width < 600 ? 32 : 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ).animate().fadeIn(duration: 1000.ms).slideY(duration: 800.ms),

          const SizedBox(height: 50),

          LayoutBuilder(
            builder: (context, constraints) {
              return Wrap(
                spacing: 30,
                runSpacing: 40,
                children: [
                  ProjectCard(
                    title: 'JobHouse App',
                    imagePath: 'assets/images/jbh.png',
                    description:
                        'Platform connecting skilled labor workers with clients for job discovery, hiring and profile building.',
                    technologies: [
                      'Flutter',
                      'Firebase',
                      'Location Services',
                      'Google Maps',
                      'NLP',
                    ],
                    onTap: () {},
                    githubUrl: 'https://github.com/Buddy-github/Fyp-project',
                  ).animate().fadeIn(duration: 800.ms, delay: 200.ms).slideY(),

                  ProjectCard(
                    title: 'POS System',
                    imagePath: 'assets/images/pos.png',
                    description:
                        'Grocery store billing system with complete inventory management, automatic receipt printing, sales analytics, and customer database.',
                    technologies: ['Flutter', 'SQLite', 'Bluetooth Printer'],
                    onTap: () {},
                    githubUrl: 'https://github.com/ibadurrehman1/pos-system',
                  ).animate().fadeIn(duration: 800.ms, delay: 400.ms).slideY(),

                  ProjectCard(
                    title: 'CarTravel',
                    imagePath: 'assets/images/travel.png',
                    description:
                        'Inter-city passenger travel platform connecting travelers with drivers for safe, affordable journeys between cities with real-time tracking.',
                    technologies: [
                      'Flutter',
                      'GPS Tracking',
                      'Payment Gateway',
                    ],
                    onTap: () {},
                    githubUrl: 'https://github.com/ibadurrehman1/cartravel',
                  ).animate().fadeIn(duration: 800.ms, delay: 600.ms).slideY(),

                  ProjectCard(
                    title: 'WeatherApp',
                    imagePath: 'assets/images/weather.png',
                    description:
                        'Modern weather forecasting application with location-based services, severe weather alerts, and beautiful UI visualizations.',
                    technologies: [
                      'Flutter',
                      'Weather API',
                      'Maps Integration',
                    ],
                    onTap: () {},
                    githubUrl: 'https://github.com/ibadurrehman1/weatherapp',
                  ).animate().fadeIn(duration: 800.ms, delay: 800.ms).slideY(),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width < 900 ? 20 : 100,
        vertical: 60,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          // BOTTOM BACKGROUND COLOR
          colors: [
            const Color.fromARGB(244, 17, 19, 17).withOpacity(0.3),
            const Color.fromARGB(235, 0, 0, 0),
          ],
        ),
      ),
      child: Column(
        children: [
          Text(
            'Get In Touch',
            style: GoogleFonts.poppins(
              fontSize: MediaQuery.of(context).size.width < 600 ? 32 : 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ).animate().fadeIn(duration: 1000.ms).slideY(duration: 800.ms),

          const SizedBox(height: 30),

          Text(
            'Let\'s create something amazing together',
            style: GoogleFonts.poppins(
              fontSize: 20,
              color: Colors.white.withOpacity(0.8),
            ),
          ).animate().fadeIn(duration: 1000.ms, delay: 200.ms),

          const SizedBox(height: 50),

          LayoutBuilder(
            builder: (context, constraints) {
              Widget leftSide = GlassmorphismCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Contact Info",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 30),

                    _buildContactInfo(
                      Icons.email,
                      "Email",
                      "ibad6206@gmail.com",
                    ),
                    const SizedBox(height: 20),

                    _buildContactInfo(Icons.phone, "Phone", "+923215105227"),
                    const SizedBox(height: 20),

                    _buildContactInfo(
                      Icons.location_on,
                      "Location",
                      "Rawalpindi, Pakistan",
                    ),
                    const SizedBox(height: 20),

                    _buildContactInfo(
                      Icons.code,
                      "GitHub",
                      "https://github.com/dashboard",
                    ),
                    const SizedBox(height: 20),

                    _buildContactInfo(
                      Icons.work,
                      "LinkedIn",
                      "https://www.linkedin.com/in/ibad-ur-rehman-1a3a6324a/",
                    ),
                  ],
                ),
              );

              Widget rightSide = GlassmorphismCard(
                child: Column(
                  children: [
                    _buildContactField('Name', Icons.person),
                    _buildContactField('Email', Icons.email),
                    _buildContactField('Message', Icons.message, maxLines: 4),
                    const SizedBox(height: 30),
                    _buildSubmitButton(),
                  ],
                ),
              );

              // MOBILE VIEW (STACK)
              if (constraints.maxWidth < 900) {
                return Column(
                  children: [leftSide, const SizedBox(height: 30), rightSide],
                );
              }

              // DESKTOP VIEW (SIDE BY SIDE)
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: leftSide),
                  const SizedBox(width: 40),
                  Expanded(child: rightSide),
                ],
              );
            },
          ),

          const SizedBox(height: 50),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSocialIcon(Icons.linked_camera, () {}),
              _buildSocialIcon(Icons.code, () {}),
              _buildSocialIcon(Icons.alternate_email, () {}),
            ],
          ).animate().fadeIn(duration: 1000.ms, delay: 600.ms),
        ],
      ),
    );
  }

  Widget _buildContactField(String label, IconData icon, {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: TextField(
        maxLines: maxLines,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
          prefixIcon: Icon(icon, color: Colors.white.withOpacity(0.7)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.blue),
          ),
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Colors.blue, Colors.purple]),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.3),
              blurRadius: 15,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Text(
          'Send Message',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.3)),
              gradient: LinearGradient(
                colors: [
                  Colors.white.withOpacity(0.1),
                  Colors.white.withOpacity(0.05),
                ],
              ),
            ),
            child: Icon(icon, color: Colors.white.withOpacity(0.8)),
          ),
        ),
      ),
    );
  }

  Widget _buildContactInfo(IconData icon, String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.blueAccent, size: 24),

        const SizedBox(width: 15),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.white.withOpacity(0.6),
                ),
              ),

              const SizedBox(height: 4),

              SelectableText(
                value,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
