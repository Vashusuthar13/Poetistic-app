import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:poetistic/utills/app_theme.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;

  final List<_DrawerItem> _items = const [
    _DrawerItem(icon: Icons.music_note_outlined, label: 'Poetry Events'),
    _DrawerItem(icon: Icons.mic_none_rounded, label: 'Listen Shayari'),
    _DrawerItem(icon: Icons.sentiment_satisfied_alt_outlined, label: 'Shayari Moods'),
    _DrawerItem(icon: Icons.edit_note_rounded, label: 'Writers'),
    _DrawerItem(icon: Icons.bar_chart_rounded, label: 'Leaderboard'),
    _DrawerItem(icon: Icons.article_outlined, label: 'Blog'),
    _DrawerItem(icon: Icons.search_rounded, label: 'Search'),
    _DrawerItem(
      icon: Icons.phone_iphone_rounded,
      label: 'Shayari On Whatsapp',
      isExternal: true,
    ),
    _DrawerItem(icon: Icons.sentiment_satisfied_outlined, label: 'Help & Support'),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppTheme.cream,
      width: MediaQuery.of(context).size.width * 0.78,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(0),
          bottomRight: Radius.circular(0),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 16.h, 16.w, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FadeTransition(
                    opacity: _fadeAnim,
                    child: SvgPicture.asset('assets/logo/logo.svg', height: 28.h),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    behavior: HitTestBehavior.opaque,
                    child: Padding(
                      padding: EdgeInsets.all(6.w),
                      child: Icon(Icons.close_rounded,
                          color: AppTheme.grey600, size: 22.sp),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 28.h),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                physics: const BouncingScrollPhysics(),
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  return _AnimatedDrawerRow(
                    item: _items[index],
                    index: index,
                    parentController: _controller,
                  );
                },
              ),
            ),
            FadeTransition(
              opacity: _fadeAnim,
              child: Padding(
                padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
                child: Row(
                  children: [
                    _SocialIcon(icon: Icons.smart_display_outlined),
                    SizedBox(width: 20.w),
                    _SocialIcon(icon: Icons.chat_bubble_outline_rounded),
                    SizedBox(width: 20.w),
                    _SocialIcon(icon: Icons.camera_alt_outlined),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerItem {
  final IconData icon;
  final String label;
  final bool isExternal;

  const _DrawerItem({
    required this.icon,
    required this.label,
    this.isExternal = false,
  });
}

class _AnimatedDrawerRow extends StatefulWidget {
  final _DrawerItem item;
  final int index;
  final AnimationController parentController;

  const _AnimatedDrawerRow({
    required this.item,
    required this.index,
    required this.parentController,
  });

  @override
  State<_AnimatedDrawerRow> createState() => _AnimatedDrawerRowState();
}

class _AnimatedDrawerRowState extends State<_AnimatedDrawerRow>
    with SingleTickerProviderStateMixin {
  late Animation<double> _fade;
  late Animation<Offset> _slide;
  late AnimationController _pressCtrl;
  late Animation<double> _pressAnim;

  @override
  void initState() {
    super.initState();

    final double start = (widget.index * 0.06).clamp(0.0, 0.7);
    final double end = (start + 0.35).clamp(0.0, 1.0);

    _fade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: widget.parentController,
        curve: Interval(start, end, curve: Curves.easeOut),
      ),
    );

    _slide = Tween<Offset>(
      begin: const Offset(-0.15, 0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: widget.parentController,
        curve: Interval(start, end, curve: Curves.easeOut),
      ),
    );

    _pressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _pressAnim = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(parent: _pressCtrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: ScaleTransition(
          scale: _pressAnim,
          child: GestureDetector(
            onTapDown: (_) => _pressCtrl.forward(),
            onTapUp: (_) {
              _pressCtrl.reverse();
              Navigator.of(context).pop();
            },
            onTapCancel: () => _pressCtrl.reverse(),
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 11.h),
              child: Row(
                children: [
                  Icon(
                    widget.item.icon,
                    color: AppTheme.black,
                    size: 22.sp,
                  ),
                  SizedBox(width: 18.w),
                  Expanded(
                    child: Text(
                      widget.item.label,
                      style: GoogleFonts.lato(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.black,
                      ),
                    ),
                  ),
                  Icon(
                    widget.item.isExternal
                        ? Icons.open_in_new_rounded
                        : Icons.chevron_right_rounded,
                    color: AppTheme.grey400,
                    size: 18.sp,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SocialIcon extends StatefulWidget {
  final IconData icon;
  const _SocialIcon({required this.icon});

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _scale = Tween<double>(begin: 1.0, end: 0.88).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: GestureDetector(
        onTapDown: (_) => _ctrl.forward(),
        onTapUp: (_) => _ctrl.reverse(),
        onTapCancel: () => _ctrl.reverse(),
        child: Container(
          width: 34.w,
          height: 34.w,
          decoration: BoxDecoration(
            border: Border.all(
                color: AppTheme.grey400.withOpacity(0.35), width: 1.5),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Icon(widget.icon, color: AppTheme.black, size: 20.sp),
        ),
      ),
    );
  }
}
