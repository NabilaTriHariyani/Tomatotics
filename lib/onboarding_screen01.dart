import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'onboarding_screen02.dart';

class OnboardingScreen1 extends StatelessWidget {
  const OnboardingScreen1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        // Tentukan values berdasarkan screen size
        final bool isMobile = sizingInformation.isMobile;
        final bool isTablet = sizingInformation.isTablet;
        
        // Adaptive values
        final double imageMargin = isMobile ? 20 : 40;
        final double imageSize = isMobile ? 120 : 100;
        final double titleFontSize = isMobile ? 24 : 28;
        final double bodyFontSize = isMobile ? 14 : 16;
        final double buttonFontSize = isMobile ? 16 : 18;
        final double horizontalPadding = isMobile ? 24 : 32;

        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Column(
              children: [
                // Skip button
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: EdgeInsets.all(isMobile ? 16 : 20),
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, '/main');
                      },
                      child: Text(
                        'Lewati',
                        style: GoogleFonts.jomolhari(
                          color: const Color(0xFF4C763B),
                          fontSize: isMobile ? 14 : 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),

                // Image section
                Expanded(
                  flex: isMobile ? 3 : 2,
                  child: Container(
                    margin: EdgeInsets.all(imageMargin),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: const Color(0xFFF8F9FA),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        'assets/tomato.png',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: const Color(0xFFE8F5E8),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.eco,
                                  size: imageSize,
                                  color: const Color(0xFF4C763B),
                                ),
                                const SizedBox(height: 20),
                                Text(
                                  'Tanaman Tomat Sehat',
                                  style: GoogleFonts.jomolhari(
                                    color: const Color(0xFF4C763B),
                                    fontSize: isMobile ? 14 : 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),

                // Text content section
                Expanded(
                  flex: isMobile ? 2 : 1,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Selamat Datang di',
                          style: GoogleFonts.jomolhari(
                            color: const Color(0xFF4C763B),
                            fontSize: titleFontSize,
                            fontWeight: FontWeight.w700,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: isMobile ? 4 : 8),
                        Text(
                          'Kebun Cerdas Anda',
                          style: GoogleFonts.jomolhari(
                            color: const Color(0xFF4C763B),
                            fontSize: titleFontSize,
                            fontWeight: FontWeight.w700,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: isMobile ? 16 : 24),
                        Text(
                          'Pantau dan atur kebun hidroponik Anda secara otomatis dengan bantuan teknologi AI. Tanam lebih mudah, hasil lebih maksimal.',
                          style: GoogleFonts.jomolhari(
                            color: Colors.grey[700],
                            fontSize: bodyFontSize,
                            fontWeight: FontWeight.w400,
                            height: 1.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),

                // Next button
                Container(
                  padding: EdgeInsets.all(isMobile ? 24 : 32),
                  child: SizedBox(
                    width: double.infinity,
                    height: isMobile ? 50 : 56,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/onboarding2');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4C763B),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(isMobile ? 12 : 16),
                        ),
                        elevation: 4,
                        shadowColor: const Color(0xFF4C763B).withOpacity(0.3),
                      ),
                      child: Text(
                        'Berikutnya',
                        style: GoogleFonts.jomolhari(
                          fontSize: buttonFontSize,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}