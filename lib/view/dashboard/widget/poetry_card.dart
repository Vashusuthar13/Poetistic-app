import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:poetistic/models/mock_models.dart';
import 'package:poetistic/utills/app_theme.dart';

class PoetryCard extends StatefulWidget {
  final Poetry poetry;
  const PoetryCard({super.key, required this.poetry});

  @override
  State<PoetryCard> createState() => _PoetryCardState();
}

class _PoetryCardState extends State<PoetryCard>
    with SingleTickerProviderStateMixin {
  bool _isLiked = false;
  bool _isBookmarked = false;
  late AnimationController _heartCtrl;
  late Animation<double> _heartScale;

  @override
  void initState() {
    super.initState();
    _heartCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _heartScale = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.4), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.4, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _heartCtrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _heartCtrl.dispose();
    super.dispose();
  }

  void _toggleLike() {
    setState(() => _isLiked = !_isLiked);
    _heartCtrl.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.r),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              widget.poetry.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: AppTheme.cardBg),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.1),
                    Colors.black.withOpacity(0.55),
                    Colors.black.withOpacity(0.85),
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),
          if (widget.poetry.isGift)
            Positioned(
              top: 14,
              right: 14,
              child: _GiftBadge(),
            ),
          Positioned(
            bottom: 52,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'ðetistic',
                style: GoogleFonts.playfairDisplay(
                  color: Colors.white.withOpacity(0.35),
                  fontSize: 11.sp,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
          Positioned(
            left: 18.w,
            right: 18.w,
            top: 0,
            bottom: 55,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.poetry.text,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.notoSansDevanagari(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                      height: 1.7,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    widget.poetry.poet,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.lato(
                      fontSize: 12.sp,
                      color: Colors.white.withOpacity(0.7),
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
              child: Row(
                children: [
                  ScaleTransition(
                    scale: _heartScale,
                    child: GestureDetector(
                      onTap: _toggleLike,
                      child: Icon(
                        _isLiked
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: _isLiked ? Colors.redAccent : Colors.white,
                        size: 22.sp,
                      ),
                    ),
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    '${widget.poetry.likes + (_isLiked ? 1 : 0)}',
                    style: GoogleFonts.lato(
                      color: Colors.white,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: 16.w),
                  GestureDetector(
                    onTap: () {},
                    child: Icon(Icons.share_rounded, color: Colors.white, size: 20.sp),
                  ),
                  SizedBox(width: 14.w),
                  GestureDetector(
                    onTap: () {},
                    child: Icon(Icons.send_rounded, color: Colors.white, size: 20.sp),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {},
                    child: Icon(Icons.download_rounded, color: Colors.white, size: 20.sp),
                  ),
                  SizedBox(width: 14.w),
                  GestureDetector(
                    onTap: () => setState(() => _isBookmarked = !_isBookmarked),
                    child: Icon(
                      _isBookmarked
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      color: _isBookmarked ? AppTheme.accent : Colors.white,
                      size: 22.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GiftBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: AppTheme.accent,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.card_giftcard_rounded, size: 13.sp, color: AppTheme.black),
          SizedBox(width: 4.w),
          Text(
            'Gift',
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w700,
              color: AppTheme.black,
            ),
          ),
        ],
      ),
    );
  }
}
