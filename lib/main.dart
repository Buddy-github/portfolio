import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scroll_to_index/scroll_to_index.dart';
import 'widgets/hero_section.dart';
import 'widgets/portfolio_sections.dart';
import 'widgets/animated_background.dart';

bool isMobile(BuildContext context) => MediaQuery.of(context).size.width < 600;

bool isTablet(BuildContext context) => MediaQuery.of(context).size.width < 900;

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Developer Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
        fontFamily: GoogleFonts.poppins().fontFamily,
        scaffoldBackgroundColor: Colors.transparent,
      ),
      home: const PortfolioHomePage(),
    );
  }
}

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final AutoScrollController _scrollController = AutoScrollController();

  final aboutKey = GlobalKey();
  final skillsKey = GlobalKey();
  final projectsKey = GlobalKey();
  final contactKey = GlobalKey();

  bool _isScrolled = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      setState(() {
        _isScrolled = _scrollController.offset > 100;
      });
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // Hero Section with particles
            AnimatedBackgroundWidget(
              showParticles: true,
              child: HeroSection(
                onNavigateToContact: () {
                  _scrollToSection(5);
                },
              ),
            ),
            // Portfolio Sections without particles
            AnimatedBackgroundWidget(
              showParticles: false,
              child: const PortfolioSections(),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(70),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        color: _isScrolled ? Colors.black.withOpacity(0.8) : Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: _isScrolled
                    ? Colors.white.withOpacity(0.1)
                    : Colors.transparent,
                width: 1,
              ),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width < 800 ? 20 : 50,
                vertical: 15,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Logo/Name
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () => _scrollToSection(0),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        child: Text(
                          'Portfolio',
                          style: GoogleFonts.poppins(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            shadows: _isScrolled
                                ? []
                                : [
                                    Shadow(
                                      color: Colors.grey.withOpacity(0.5),
                                      blurRadius: 10,
                                    ),
                                  ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Navigation Items
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: isMobile(context)
                        ? SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              alignment: WrapAlignment.end,
                              children: [
                                _buildNavButton(
                                  'About',
                                  1,
                                  compact:
                                      MediaQuery.of(context).size.width < 600,
                                ),
                                _buildNavButton(
                                  'Skills',
                                  2,
                                  compact:
                                      MediaQuery.of(context).size.width < 600,
                                ),

                                _buildNavButton(
                                  'Projects',
                                  3,
                                  compact:
                                      MediaQuery.of(context).size.width < 600,
                                ),

                                _buildNavButton(
                                  'Contact',
                                  4,
                                  compact:
                                      MediaQuery.of(context).size.width < 600,
                                ),
                              ],
                            ),
                          )
                        : Row(
                            children: [
                              _buildNavButton('About', 1),
                              _buildNavButton('Skills', 2),
                              _buildNavButton('Projects', 3),
                              _buildNavButton('Contact', 4),
                            ],
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavButton(
    String text,
    int sectionIndex, {
    bool compact = false,
  }) {
    return GestureDetector(
      onTap: () => _scrollToSection(sectionIndex),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 10 : 20,
          vertical: compact ? 6 : 10,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.white.withOpacity(0.3)),
        ),
        child: Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: compact ? 12 : 14,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  void _scrollToSection(int sectionIndex) {
    switch (sectionIndex) {
      case 0:
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
        break;
      case 1:
        _scrollController.animateTo(
          MediaQuery.of(context).size.height,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
        break;
      case 2:
        _scrollController.animateTo(
          MediaQuery.of(context).size.height * 2,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
        break;
      case 3:
        _scrollController.animateTo(
          MediaQuery.of(context).size.height * 3,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
        break;
      case 4:
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
        break;
      case 5:
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
        break;
    }
  }
}
