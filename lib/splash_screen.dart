import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _dropAnimation;
  late Animation<double> _spreadAnimation;
  late Animation<double> _textFlipAnimation;

  final String targetText = "TOMATOTICS";
  final String slogan = "Your Tomato Companion";
  List<String> currentLetters = [];
  
  // TAMBAHIN variable untuk simpan screen size
  double? _screenHeight;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );
    
    // Initialize dengan huruf acak
    currentLetters = List.generate(targetText.length, 
        (index) => _getRandomLetter());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    
    // DAPATKAN screen size di sini
    _screenHeight = MediaQuery.of(context).size.height;
    
    _initializeAnimations();
    _startSplashSequence();
  }

  void _initializeAnimations() {
    // PAKAI _screenHeight yang sudah disimpan
    _dropAnimation = Tween<double>(
      begin: -100, 
      end: (_screenHeight! / 2) - 50
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.3, curve: Curves.bounceOut),
    ));

    _spreadAnimation = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(
          parent: _controller,
          curve: const Interval(0.3, 0.5, curve: Curves.easeInOut),
        ));

    _textFlipAnimation = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(
          parent: _controller,
          curve: const Interval(0.5, 1.0, curve: Curves.easeInOut),
        ));
  }

  void _startSplashSequence() {
    // Initialize dengan huruf acak
    currentLetters = List.generate(targetText.length, 
        (index) => _getRandomLetter());

    _controller.forward().then((_) {
      // Setelah animasi selesai, navigasi ke onboarding
      Future.delayed(const Duration(milliseconds: 1000), () {
        Navigator.pushReplacementNamed(context, '/onboarding');
      });
    });

    // Animasi huruf berubah secara bertahap
    Future.delayed(const Duration(milliseconds: 1600), () {
      _animateTextFormation();
    });
  }

  void _animateTextFormation() {
    const totalDuration = 1200; // ms
    final perLetterDelay = totalDuration ~/ targetText.length;

    for (int i = 0; i < targetText.length; i++) {
      Future.delayed(Duration(milliseconds: i * perLetterDelay), () {
        if (mounted) {
          setState(() {
            currentLetters[i] = targetText[i];
          });
        }
      });
    }
  }

  String _getRandomLetter() {
    const letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    return letters[DateTime.now().millisecond % letters.length];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            children: [
              // Background hijau yang menyebar
              if (_controller.value > 0.3)
                Container(
                  color: const Color(0xFF4C763B),
                  width: double.infinity,
                  height: double.infinity,
                  child: CustomPaint(
                    painter: _GreenSpreadPainter(_spreadAnimation.value),
                  ),
                ),

              // Tetes hijau yang jatuh
              Positioned(
                left: MediaQuery.of(context).size.width / 2 - 25,
                top: _dropAnimation.value,
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: const Color(0xFF4C763B),
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF4C763B).withOpacity(0.5),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
              ),

              // Text TOMATOTICS dengan efek flip
              if (_controller.value > 0.5)
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(targetText.length, (index) {
                          return _buildFlipLetter(
                            currentLetters[index],
                            index,
                            targetText[index],
                          );
                        }),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Slogan
                      if (_controller.value > 0.8)
                        FadeTransition(
                          opacity: _textFlipAnimation,
                          child: Text(
                            slogan,
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w300,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFlipLetter(String currentChar, int index, String targetChar) {
    final flipValue = _textFlipAnimation.value;
    final isFlipping = currentChar != targetChar && flipValue > 0.5;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      child: Stack(
        children: [
          // Background card untuk efek flip
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 30,
            height: 40,
            decoration: BoxDecoration(
              color: isFlipping ? const Color(0xFF4C763B) : Colors.transparent,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: Colors.white.withOpacity(0.5),
                width: 1,
              ),
            ),
            child: Center(
              child: Text(
                isFlipping ? currentChar : targetChar,
                style: GoogleFonts.orbitron(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

// Custom painter untuk efek menyebar
class _GreenSpreadPainter extends CustomPainter {
  final double spreadValue;

  _GreenSpreadPainter(this.spreadValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF4C763B)
      ..style = PaintingStyle.fill;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = spreadValue * size.width * 0.8;

    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant _GreenSpreadPainter oldDelegate) {
    return oldDelegate.spreadValue != spreadValue;
  }
}