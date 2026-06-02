import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:poetistic/utills/app_theme.dart';
import 'package:poetistic/view/auth/login/login_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  final _ctrl = Get.find<LoginController>();
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;
  late Animation<double> _logoScale;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200));
    _slideController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900));

    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _fadeController, curve: Curves.easeOut));

    _slideAnim = Tween<Offset>(
        begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(CurvedAnimation(
        parent: _slideController, curve: Curves.easeOutCubic));

    _logoScale = Tween<double>(begin: 0.6, end: 1.0).animate(
        CurvedAnimation(parent: _fadeController, curve: Curves.elasticOut));

    Future.delayed(const Duration(milliseconds: 100), () {
      _fadeController.forward();
      _slideController.forward();
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cream,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 28.w),
          child: Column(
            children: [
              SizedBox(height: 20.h),
              Align(
                alignment: Alignment.topLeft,
                child: FadeTransition(
                  opacity: _fadeAnim,
                  child: TextButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.arrow_back_ios_new_rounded,
                        size: 14.sp, color: AppTheme.grey600),
                    label: Text('Back',
                        style: GoogleFonts.lato(
                            color: AppTheme.grey600, fontSize: 14.sp)),
                  ),
                ),
              ),
              const Spacer(flex: 2),
              ScaleTransition(
                scale: _logoScale,
                child: FadeTransition(
                  opacity: _fadeAnim,
                  child: Column(
                    children: [
                      _LogoWidget(),
                      SizedBox(height: 32.h),
                      Text(
                        'A home for words that move you',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 19.sp,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.black,
                          height: 1.3,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        'Read, write, and share poetry with\npeople who actually feel it',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.lato(
                          fontSize: 12.sp,
                          color: AppTheme.grey600,
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(flex: 3),
              SlideTransition(
                position: _slideAnim,
                child: FadeTransition(
                  opacity: _fadeAnim,
                  child: Column(
                    children: [
                      _AuthButton(
                        onTap: _ctrl.loginWithGoogle,
                        backgroundColor: AppTheme.black,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _GoogleIcon(),
                            SizedBox(width: 12.w),
                            Text(
                              'Continue With Google',
                              style: GoogleFonts.lato(
                                color: Colors.white,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 14.h),
                      _AuthButton(
                        onTap: _ctrl.loginWithPhone,
                        backgroundColor: Colors.transparent,
                        border: Border.all(color: AppTheme.grey400, width: 1.5),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.phone_outlined,
                                color: AppTheme.black, size: 18.sp),
                            SizedBox(width: 12.w),
                            Text(
                              'Continue With Phone',
                              style: GoogleFonts.lato(
                                color: AppTheme.black,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 18.h),
                      Row(
                        children: [
                          Expanded(
                              child: Divider(
                                  color: AppTheme.grey400.withOpacity(0.5))),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12.w),
                            child: Text('or',
                                style: GoogleFonts.lato(
                                    color: AppTheme.grey400, fontSize: 13.sp)),
                          ),
                          Expanded(
                              child: Divider(
                                  color: AppTheme.grey400.withOpacity(0.5))),
                        ],
                      ),
                      SizedBox(height: 18.h),
                      _AuthButton(
                        onTap: _ctrl.loginWithEmail,
                        backgroundColor: AppTheme.grey100,
                        child: Text(
                          'Continue with Email',
                          style: GoogleFonts.lato(
                            color: AppTheme.grey400,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 28.h),
              FadeTransition(
                opacity: _fadeAnim,
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: GoogleFonts.lato(
                        color: AppTheme.grey400, fontSize: 12.sp),
                    children: [
                      const TextSpan(text: 'By continuing, you agree to our '),
                      TextSpan(
                        text: 'Terms of Service',
                        style: GoogleFonts.lato(
                            color: AppTheme.black,
                            decoration: TextDecoration.underline,
                            fontSize: 12.sp),
                      ),
                      const TextSpan(text: ' and '),
                      TextSpan(
                        text: 'Privacy Policy',
                        style: GoogleFonts.lato(
                            color: AppTheme.black,
                            decoration: TextDecoration.underline,
                            fontSize: 12.sp),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _AuthButton extends StatefulWidget {
  final VoidCallback onTap;
  final Color backgroundColor;
  final Widget child;
  final BoxBorder? border;

  const _AuthButton({
    required this.onTap,
    required this.backgroundColor,
    required this.child,
    this.border,
  });

  @override
  State<_AuthButton> createState() => _AuthButtonState();
}

class _AuthButtonState extends State<_AuthButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressController;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _pressController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 120));
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.96).animate(
        CurvedAnimation(parent: _pressController, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _pressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnim,
      child: GestureDetector(
        onTapDown: (_) => _pressController.forward(),
        onTapUp: (_) {
          _pressController.reverse();
          widget.onTap();
        },
        onTapCancel: () => _pressController.reverse(),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: double.infinity,
          height: 48.h,
          decoration: BoxDecoration(
            color: widget.backgroundColor,
            borderRadius: BorderRadius.circular(14.r),
            border: widget.border,
            boxShadow: widget.backgroundColor == AppTheme.black
                ? [
              BoxShadow(
                color: AppTheme.black.withOpacity(0.25),
                blurRadius: 16,
                offset: const Offset(0, 6),
              )
            ]
                : null,
          ),
          child: Center(child: widget.child),
        ),
      ),
    );
  }
}

class _LogoWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset('assets/logo/logo.svg', height: 36.h);
  }
}

class _GoogleIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 18.w,
      height: 18.w,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          'G',
          style: GoogleFonts.lato(
            color: const Color(0xFF4285F4),
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
