import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:poetistic/data/mock_data.dart';
import 'package:poetistic/utills/app_theme.dart';
import 'package:poetistic/view/dashboard/dashboard_controller.dart';
import 'package:poetistic/view/dashboard/widget/audio_player_card.dart';
import 'package:poetistic/view/dashboard/widget/mood_card.dart';
import 'package:poetistic/view/dashboard/widget/poetry_card.dart';
import 'package:poetistic/view/drawer/app_drawer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> with TickerProviderStateMixin {
  final _ctrl = Get.find<DashboardController>();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late AnimationController _fadeInController;
  late Animation<double> _fadeInAnim;

  @override
  void initState() {
    super.initState();
    _fadeInController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));
    _fadeInAnim = CurvedAnimation(
        parent: _fadeInController, curve: Curves.easeOut);
    _fadeInController.forward();
  }

  @override
  void dispose() {
    _fadeInController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppTheme.cream,
      drawer: const AppDrawer(),
      body: FadeTransition(
        opacity: _fadeInAnim,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            _buildAppBar(),
            SliverToBoxAdapter(child: _buildPoetRow()),
            SliverToBoxAdapter(child: _buildSectionHeader('Today\'s top 5')),
            SliverToBoxAdapter(child: _buildPoetryCarousel()),
            SliverToBoxAdapter(child: SizedBox(height: 20.h)),
            SliverToBoxAdapter(child: _buildGenreRow()),
            SliverToBoxAdapter(child: _buildSectionHeaderWithSeeAll('Moods')),
            SliverToBoxAdapter(child: _buildMoodsGrid()),
            SliverToBoxAdapter(child: _buildSectionHeaderWithSeeAll('Audio')),
            SliverToBoxAdapter(child: _buildAudioPlayer()),
            SliverToBoxAdapter(child: _buildLatestRelease()),
            SliverToBoxAdapter(child: _buildShopNow()),
            SliverToBoxAdapter(child: SizedBox(height: 32.h)),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      backgroundColor: AppTheme.cream,
      floating: true,
      snap: true,
      elevation: 0,
      leading: GestureDetector(
        onTap: () => _scaffoldKey.currentState?.openDrawer(),
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _menuLine(18.w),
              _menuLine(14.w),
              _menuLine(10.w),
            ],
          ),
        ),
      ),
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset('assets/logo/logo.svg', height: 28.h),
        ],
      ),
      actions: [
        Container(
          margin: EdgeInsets.only(right: 8.w),
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
          decoration: BoxDecoration(
            border: Border.all(color: AppTheme.grey400.withOpacity(0.4)),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Row(
            children: [
              Text('हिंदी',
                  style: GoogleFonts.lato(fontSize: 12.sp, color: AppTheme.black)),
              Icon(Icons.keyboard_arrow_down_rounded,
                  size: 16.sp, color: AppTheme.black),
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.only(right: 16.w),
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: AppTheme.accent,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Row(
            children: [
              Icon(Icons.circle, size: 10.sp, color: AppTheme.black),
              SizedBox(width: 4.w),
              Text('0',
                  style: GoogleFonts.lato(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.black)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _menuLine(double width) {
    return Container(
      height: 1.8,
      width: width,
      decoration: BoxDecoration(
        color: AppTheme.black,
        borderRadius: BorderRadius.circular(2.r),
      ),
    );
  }

  Widget _buildPoetRow() {
    return SizedBox(
      height: 88.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: MockData.poets.length,
        itemBuilder: (context, index) {
          final poet = MockData.poets[index];
          return _PoetAvatar(poet: poet, index: index);
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 18.h, 20.w, 12.h),
      child: Text(
        title,
        style: GoogleFonts.playfairDisplay(
          fontSize: 17.sp,
          fontWeight: FontWeight.w700,
          color: AppTheme.black,
        ),
      ),
    );
  }

  Widget _buildSectionHeaderWithSeeAll(String title) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 22.h, 20.w, 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.playfairDisplay(
              fontSize: 17.sp,
              fontWeight: FontWeight.w700,
              color: AppTheme.black,
            ),
          ),
          Text(
            'See all >',
            style: GoogleFonts.lato(
              fontSize: 11.sp,
              color: AppTheme.grey600,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPoetryCarousel() {
    return Column(
      children: [
        SizedBox(
          height: 260.h,
          child: PageView.builder(
            controller: _ctrl.pageController,
            physics: const BouncingScrollPhysics(),
            itemCount: MockData.topPoetry.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: PoetryCard(poetry: MockData.topPoetry[index]),
              );
            },
          ),
        ),
        SizedBox(height: 14.h),
        SmoothPageIndicator(
          controller: _ctrl.pageController,
          count: MockData.topPoetry.length,
          effect: ExpandingDotsEffect(
            dotHeight: 6.h,
            dotWidth: 6.w,
            activeDotColor: AppTheme.black,
            dotColor: AppTheme.grey400,
            expansionFactor: 3,
          ),
        ),
        SizedBox(height: 8.h),
      ],
    );
  }

  Widget _buildGenreRow() {
    return SizedBox(
      height: 95.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: MockData.genres.length,
        itemBuilder: (context, index) {
          final genre = MockData.genres[index];
          return _GenreCard(genre: genre, index: index);
        },
      ),
    );
  }

  Widget _buildMoodsGrid() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: GridView.builder(
        padding: EdgeInsets.all(0),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10.w,
          mainAxisSpacing: 10.h,
          childAspectRatio: 0.85,
        ),
        itemCount: MockData.moods.length,
        itemBuilder: (context, index) {
          return MoodCard(mood: MockData.moods[index], index: index);
        },
      ),
    );
  }

  Widget _buildAudioPlayer() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: AudioPlayerWidget(track: MockData.audio),
    );
  }

  Widget _buildLatestRelease() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Latest Release',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.black,
                  ),
                ),
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 8.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Icon(Icons.play_arrow_rounded,
                          color: Colors.white, size: 16.sp),
                    ),
                    SizedBox(width: 8.w),
                    Container(
                      padding: EdgeInsets.all(4.w),
                      decoration: BoxDecoration(
                        color: AppTheme.black,
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Icon(Icons.open_in_new_rounded,
                          color: Colors.white, size: 14.sp),
                    ),
                  ],
                ),
              ],
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(14.r),
            child: Stack(
              children: [
                Container(
                  height: 200.h,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF1a0a00), Color(0xFF3d1a00)],
                    ),
                  ),
                ),
                Positioned.fill(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'इश्क़-जुलाहे',
                          style: GoogleFonts.playfairDisplay(
                            color: AppTheme.accent,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          'NAAM RAKH\nLO NA APNI\nAANKHON M...',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.playfairDisplay(
                            color: AppTheme.accent,
                            fontSize: 19.sp,
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          'VIKAS RANA \'FIKR\'',
                          style: GoogleFonts.lato(
                            color: AppTheme.accent.withOpacity(0.7),
                            fontSize: 11.sp,
                            letterSpacing: 2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      width: 50.w,
                      height: 50.w,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.4),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(Icons.play_arrow_rounded,
                          color: Colors.white, size: 28.sp),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Text(
                    'ðetistic',
                    style: GoogleFonts.lato(
                      color: Colors.white.withOpacity(0.5),
                      fontSize: 10.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShopNow() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Shop Now',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.black,
                  ),
                ),
                Text('See all >',
                    style: GoogleFonts.lato(
                        fontSize: 13.sp, color: AppTheme.grey600)),
              ],
            ),
          ),
          ...MockData.shopItems.map((item) => _ShopCard(item: item)),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
        child: Container(
          height: 60.h,
          decoration: BoxDecoration(
            color: AppTheme.black,
            borderRadius: BorderRadius.circular(36.r),
            boxShadow: [
              BoxShadow(
                color: AppTheme.black.withValues(alpha: 0.28),
                blurRadius: 28,
                spreadRadius: -4,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Obx(() => Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                  icon: Icons.home_rounded,
                  label: 'Home',
                  index: 0,
                  currentIndex: _ctrl.currentIndex.value,
                  onTap: _ctrl.setIndex),
              _NavItem(
                  icon: Icons.explore_rounded,
                  label: 'Explore',
                  index: 1,
                  currentIndex: _ctrl.currentIndex.value,
                  onTap: _ctrl.setIndex),
              _SubmitButton(
                  onTap: () => _ctrl.setIndex(2)),
              _NavItem(
                  icon: Icons.menu_book_rounded,
                  label: 'Library',
                  index: 3,
                  currentIndex: _ctrl.currentIndex.value,
                  onTap: _ctrl.setIndex),
              _NavItem(
                  icon: Icons.person_rounded,
                  label: 'Profile',
                  index: 4,
                  currentIndex: _ctrl.currentIndex.value,
                  onTap: _ctrl.setIndex),
            ],
          )),
        ),
      ),
    );
  }
}

class _PoetAvatar extends StatefulWidget {
  final dynamic poet;
  final int index;
  const _PoetAvatar({required this.poet, required this.index});

  @override
  State<_PoetAvatar> createState() => _PoetAvatarState();
}

class _PoetAvatarState extends State<_PoetAvatar>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _anim = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
        parent: _ctrl,
        curve: Interval(widget.index * 0.1, 1.0, curve: Curves.easeOut)));
    Future.delayed(Duration(milliseconds: widget.index * 60), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _anim,
      child: SlideTransition(
        position: Tween<Offset>(
            begin: const Offset(0, 0.3), end: Offset.zero)
            .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut)),
        child: Container(
          width: 75.w,
          margin: EdgeInsets.only(right: 10.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 65.w,
                height: 65.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: AppTheme.grey400.withOpacity(0.3), width: 1.5),
                ),
                child: ClipOval(
                  child: Image.network(
                    widget.poet.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AppTheme.grey800,
                      child: const Icon(Icons.person, color: Colors.white),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 5.h),
              Text(
                widget.poet.name,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.lato(
                    fontSize: 11.sp,
                    color: AppTheme.black,
                    fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GenreCard extends StatefulWidget {
  final dynamic genre;
  final int index;
  const _GenreCard({required this.genre, required this.index});

  @override
  State<_GenreCard> createState() => _GenreCardState();
}

class _GenreCardState extends State<_GenreCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressCtrl;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _pressCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 120));
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.94).animate(
        CurvedAnimation(parent: _pressCtrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _pressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnim,
      child: GestureDetector(
        onTapDown: (_) => _pressCtrl.forward(),
        onTapUp: (_) => _pressCtrl.reverse(),
        onTapCancel: () => _pressCtrl.reverse(),
        child: Container(
          width: 110.w,
          margin: EdgeInsets.only(right: 12.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: AppTheme.cardBg,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.network(
                    widget.genre.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(color: AppTheme.grey800),
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppTheme.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  left: 10,
                  right: 10,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.genre.title,
                        style: GoogleFonts.lato(
                            color: Colors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700),
                      ),
                      Text(
                        widget.genre.count,
                        style: GoogleFonts.lato(
                            color: Colors.white.withOpacity(0.7), fontSize: 11.sp),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ShopCard extends StatelessWidget {
  final dynamic item;
  const _ShopCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(
            color: AppTheme.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: Image.network(
              item.imageUrl,
              width: 70.w,
              height: 70.w,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 80.w,
                height: 80.w,
                color: AppTheme.grey100,
                child: const Icon(Icons.image, color: AppTheme.grey400),
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: GoogleFonts.playfairDisplay(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.black),
                ),
                SizedBox(height: 4.h),
                Text(
                  item.detail,
                  style: GoogleFonts.lato(
                      fontSize: 12.sp, color: AppTheme.grey600),
                ),
                SizedBox(height: 10.h),
                GestureDetector(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 16.w, vertical: 8.h),
                    decoration: BoxDecoration(
                      color: AppTheme.black,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text(
                      'Buy Now',
                      style: GoogleFonts.lato(
                          color: Colors.white,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final int index;
  final int currentIndex;
  final Function(int) onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.index,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 350));
    _scale = Tween<double>(begin: 1.0, end: 1.18).animate(
        CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut));
  }

  @override
  void didUpdateWidget(_NavItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.currentIndex == widget.index &&
        oldWidget.currentIndex != widget.index) {
      _ctrl.forward(from: 0);
    } else if (widget.currentIndex != widget.index &&
        oldWidget.currentIndex == widget.index) {
      _ctrl.reverse();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSelected = widget.currentIndex == widget.index;
    return GestureDetector(
      onTap: () => widget.onTap(widget.index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 56.w,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppTheme.accent.withValues(alpha: 0.18)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: ScaleTransition(
                scale: _scale,
                child: Icon(
                  widget.icon,
                  color: isSelected ? AppTheme.accent : AppTheme.grey600,
                  size: 22.sp,
                ),
              ),
            ),
            SizedBox(height: 2.h),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutCubic,
              style: GoogleFonts.lato(
                fontSize: isSelected ? 10.sp : 9.5.sp,
                color: isSelected ? AppTheme.accent : AppTheme.grey600,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
              ),
              child: Text(widget.label),
            ),
          ],
        ),
      ),
    );
  }
}

class _SubmitButton extends StatefulWidget {
  final VoidCallback onTap;
  const _SubmitButton({required this.onTap});

  @override
  State<_SubmitButton> createState() => _SubmitButtonState();
}

class _SubmitButtonState extends State<_SubmitButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 150));
    _scale = Tween<double>(begin: 1.0, end: 0.9)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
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
        onTapUp: (_) {
          _ctrl.reverse();
          widget.onTap();
        },
        onTapCancel: () => _ctrl.reverse(),
        child: Container(
          width: 44.w,
          height: 44.w,
          decoration: BoxDecoration(
            color: AppTheme.accent,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppTheme.accent.withValues(alpha: 0.5),
                blurRadius: 18,
                spreadRadius: 2,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(8.w),
            child: SvgPicture.asset('assets/logo/pen.svg', height: 22.h,
                colorFilter: const ColorFilter.mode(AppTheme.black, BlendMode.srcIn)),
          ),
        ),
      ),
    );
  }
}
