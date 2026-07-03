import 'package:fbrinvoices/BottomNavigationbar/bottomnavigationbar.dart';
import 'package:fbrinvoices/Constraints/constimages.dart';
import 'package:fbrinvoices/Views/Dashboard/dashboardscreen.dart';

import 'package:flutter/material.dart';

import '../Core/Prefrences.dart';
import 'loginpage.dart';


// ─── COLORS ───────────────────────────────────────────────────────────────────

class AppColors {
  static const bgTop = Color(0xffEEF0F8);
  static const bgBottom = Color(0xffF5F6FA);
  static const textDark = Color(0xff1A1A2E);
  static const textGrey = Color(0xff9CA3AF);
  static const textMid = Color(0xff6B7280);
  static const accent = Color(0xff5B52F0);
  static const accentDark = Color(0xff4338CA);
  static const dividerPurple = Color(0xff6C63FF);

  // Logo gradient
  static const logoGreen1 = Color(0xff11998E);
  static const logoGreen2 = Color(0xff38EF7D);
  static const logoBlue1 = Color(0xff2193B0);
  static const logoBlue2 = Color(0xff6DD5FA);

  // Glow
  static const glowColor = Color(0x334F46E5);

  // Button
  static const btnStart = Color(0xff4F46E5);
  static const btnEnd = Color(0xff6C63FF);
}

// ─── LOGO PAINTER ─────────────────────────────────────────────────────────────

/// Custom painter that draws the "MS" logo circle with gradient
class LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Outer circle gradient
    final circleGradient = RadialGradient(
      colors: [
        AppColors.logoGreen2.withOpacity(0.9),
        AppColors.logoGreen1,
        AppColors.logoBlue1,
      ],
      stops: const [0.0, 0.5, 1.0],
    );

    final circlePaint = Paint()
      ..shader = circleGradient.createShader(
        Rect.fromCircle(center: center, radius: radius),
      )
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius, circlePaint);

    // Inner white "M" wave line
    final wavePaint = Paint()
      ..color = Colors.white.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.09
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    final w = size.width;
    final h = size.height;

    // Draw "M" shape in center
    path.moveTo(w * 0.22, h * 0.68);
    path.lineTo(w * 0.35, h * 0.38);
    path.lineTo(w * 0.5, h * 0.58);
    path.lineTo(w * 0.65, h * 0.38);
    path.lineTo(w * 0.78, h * 0.68);

    canvas.drawPath(path, wavePaint);

    // Draw "S" curve suggestion on right
    final sPaint = Paint()
      ..color = Colors.white.withOpacity(0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.07
      ..strokeCap = StrokeCap.round;

    // Decorative dots above logo
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ─── ANIMATED LOGO ────────────────────────────────────────────────────────────

class AnimatedLogo extends StatefulWidget {
  const AnimatedLogo({super.key});

  @override
  State<AnimatedLogo> createState() => _AnimatedLogoState();
}

class _AnimatedLogoState extends State<AnimatedLogo>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();

    _scaleAnim = CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut);
    _fadeAnim = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnim,
      child: ScaleTransition(
        scale: _scaleAnim,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Glow behind logo
            Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.glowColor,
                    blurRadius: 50,
                    spreadRadius: 20,
                  ),
                  BoxShadow(
                    color: AppColors.logoGreen1.withOpacity(0.15),
                    blurRadius: 30,
                    spreadRadius: 10,
                  ),
                ],
              ),
            ),
            // Logo circle
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [
                    Color(0xff38EF7D),
                    Color(0xff11998E),
                    Color(0xff2193B0),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.logoGreen1.withOpacity(0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Center(
                child: _MsText(),
              ),
            ),
            // Decorative dots
            Positioned(
              top: 8,
              left: 18,
              child: _Dot(size: 7, color: AppColors.logoBlue2.withOpacity(0.7)),
            ),
            Positioned(
              top: 2,
              left: 36,
              child: _Dot(size: 5, color: AppColors.logoGreen2.withOpacity(0.6)),
            ),
            Positioned(
              top: 10,
              left: 50,
              child: _Dot(size: 4, color: AppColors.logoBlue1.withOpacity(0.5)),
            ),
          ],
        ),
      ),
    );
  }
}

class _MsText extends StatelessWidget {
  const _MsText();

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [Colors.white, Color(0xffE0F7FA)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(bounds),
      child: const Text(
        'MS',
        style: TextStyle(
          color: Colors.white,
          fontSize: 38,
          fontWeight: FontWeight.w900,
          letterSpacing: -1,
          height: 1,
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final double size;
  final Color color;

  const _Dot({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

// ─── ANIMATED CONTENT ─────────────────────────────────────────────────────────

class _FadeSlideIn extends StatefulWidget {
  final Widget child;
  final Duration delay;

  const _FadeSlideIn({required this.child, required this.delay});

  @override
  State<_FadeSlideIn> createState() => _FadeSlideInState();
}

class _FadeSlideInState extends State<_FadeSlideIn>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    Future.delayed(widget.delay, () {
      if (mounted) _ctrl.forward();
    });

    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

// ─── GET STARTED BUTTON ───────────────────────────────────────────────────────
class GetStartedButton extends StatefulWidget {
  const GetStartedButton({super.key});

  @override
  State<GetStartedButton> createState() => _GetStartedButtonState();
}

class _GetStartedButtonState extends State<GetStartedButton> {
  bool _pressed = false;

  void _navigate() {
    final bool isLoggedIn =
    AppPreferences.getBool(AppPreferences.isLoggedIn);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
        isLoggedIn ? const MainScreen() : const LoginPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: _navigate,
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Container(
          height: 58,
          decoration: BoxDecoration( gradient: const LinearGradient( colors: [AppColors.btnStart, AppColors.btnEnd], begin: Alignment.centerLeft, end: Alignment.centerRight, ), borderRadius: BorderRadius.circular(18), boxShadow: [ BoxShadow( color: AppColors.btnStart.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 8), ), ], ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text( 'Get Started', style: TextStyle( color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700, letterSpacing: 0.3, ), ),
              SizedBox(width: 10),
              Icon( Icons.arrow_forward_rounded, color: Colors.white, size: 22, ),
            ],
          ),
        ),
      ),
    );
  }
}
// ─── TRUST BADGES ─────────────────────────────────────────────────────────────

class TrustBadges extends StatelessWidget {
  const TrustBadges({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        _BadgeItem(text: 'Secured'),
        _BadgeDot(),
        _BadgeItem(text: 'FBR Certified'),
        _BadgeDot(),
        _BadgeItem(text: 'Enterprise Grade'),
      ],
    );
  }
}

class _BadgeItem extends StatelessWidget {
  final String text;
  const _BadgeItem({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.textGrey,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class _BadgeDot extends StatelessWidget {
  const _BadgeDot();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 6),
      child: Text(
        '·',
        style: TextStyle(
          color: AppColors.textGrey,
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

// ─── MAIN SPLASH SCREEN ───────────────────────────────────────────────────────

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final bool isLoggedIn =
    AppPreferences.getBool(AppPreferences.isLoggedIn);

    // Agar user pehle se login hai to direct dashboard par bhej do
    if (isLoggedIn) {
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => const MainScreen(),
            ),
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xffECEEF8),
              Color(0xffF5F6FA),
              Color(0xffEEF0F8),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              children: [
                const Spacer(flex: 3),

                Image.asset(ConstImages.bgimagesp),

                const Spacer(flex: 2),

                _FadeSlideIn(
                  delay: const Duration(milliseconds: 500),
                  child: Column(
                    children: [
                      const Text(
                        'CEO INTELLIGENCE SUITE',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textMid,
                          letterSpacing: 2.5,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Container(
                        width: 48,
                        height: 3,
                        decoration: BoxDecoration(
                          color: AppColors.dividerPurple,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                _FadeSlideIn(
                  delay: const Duration(milliseconds: 700),
                  child: const Text(
                    'Real-time business intelligence\nfor executive decision-making',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.textDark,
                      fontWeight: FontWeight.w500,
                      height: 1.6,
                    ),
                  ),
                ),

                const Spacer(flex: 2),

                _FadeSlideIn(
                  delay: const Duration(milliseconds: 900),
                  child: const GetStartedButton(),
                ),

                const SizedBox(height: 22),

                _FadeSlideIn(
                  delay: const Duration(milliseconds: 1100),
                  child: const TrustBadges(),
                ),

                const Spacer(flex: 2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}