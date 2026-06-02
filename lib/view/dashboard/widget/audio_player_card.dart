import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:poetistic/models/mock_models.dart';
import 'package:poetistic/utills/app_theme.dart';

class AudioPlayerWidget extends StatefulWidget {
  final AudioTrack track;
  const AudioPlayerWidget({super.key, required this.track});

  @override
  State<AudioPlayerWidget> createState() => _AudioPlayerWidgetState();
}

class _AudioPlayerWidgetState extends State<AudioPlayerWidget>
    with TickerProviderStateMixin {
  bool _isPlaying = false;
  bool _isLiked = false;
  double _progress = 0.0;
  late AnimationController _playCtrl;
  late AnimationController _progressCtrl;
  late Animation<double> _progressAnim;

  @override
  void initState() {
    super.initState();
    _playCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 200));
    _progressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 163),
    );
    _progressAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _progressCtrl, curve: Curves.linear));
    _progressAnim.addListener(() {
      if (mounted) setState(() => _progress = _progressAnim.value);
    });
  }

  @override
  void dispose() {
    _playCtrl.dispose();
    _progressCtrl.dispose();
    super.dispose();
  }

  void _togglePlay() {
    setState(() => _isPlaying = !_isPlaying);
    if (_isPlaying) {
      _playCtrl.forward();
      _progressCtrl.forward();
    } else {
      _playCtrl.reverse();
      _progressCtrl.stop();
    }
  }

  String _formatTime(double progress, String total) {
    final parts = total.split(':');
    final totalSecs = int.parse(parts[0]) * 60 + int.parse(parts[1]);
    final currentSecs = (progress * totalSecs).round();
    final m = currentSecs ~/ 60;
    final s = currentSecs % 60;
    return '${m.toString().padLeft(1, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: Image.network(
                  widget.track.imageUrl,
                  width: 54.w,
                  height: 54.w,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 54.w,
                    height: 54.w,
                    color: AppTheme.grey800,
                    child: Icon(Icons.music_note_rounded,
                        color: Colors.white, size: 24.sp),
                  ),
                ),
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.track.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.lato(
                        color: Colors.white,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      widget.track.artist,
                      style: GoogleFonts.lato(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 11.sp,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                widget.track.duration,
                style: GoogleFonts.lato(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 11.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 14.h),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _formatTime(_progress, widget.track.duration),
                    style: GoogleFonts.lato(
                        color: Colors.white.withOpacity(0.5), fontSize: 10.sp),
                  ),
                  Text(
                    widget.track.duration,
                    style: GoogleFonts.lato(
                        color: Colors.white.withOpacity(0.5), fontSize: 10.sp),
                  ),
                ],
              ),
              SizedBox(height: 6.h),
              SliderTheme(
                data: SliderThemeData(
                  thumbShape: RoundSliderThumbShape(enabledThumbRadius: 6.r),
                  overlayShape: RoundSliderOverlayShape(overlayRadius: 12.r),
                  trackHeight: 2.5,
                  thumbColor: Colors.white,
                  activeTrackColor: Colors.white,
                  inactiveTrackColor: Colors.white.withOpacity(0.2),
                  overlayColor: Colors.white.withOpacity(0.1),
                ),
                child: Slider(
                  value: _progress,
                  onChanged: (v) {
                    setState(() => _progress = v);
                    _progressCtrl.value = v;
                  },
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.repeat_rounded,
                    color: Colors.white.withOpacity(0.6), size: 22.sp),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.skip_previous_rounded,
                    color: Colors.white.withOpacity(0.8), size: 26.sp),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              GestureDetector(
                onTap: _togglePlay,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 42.w,
                  height: 42.w,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      _isPlaying
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      key: ValueKey(_isPlaying),
                      color: AppTheme.black,
                      size: 28.sp,
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.skip_next_rounded,
                    color: Colors.white.withOpacity(0.8), size: 26.sp),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              GestureDetector(
                onTap: () => setState(() => _isLiked = !_isLiked),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    _isLiked
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    key: ValueKey(_isLiked),
                    color: _isLiked ? Colors.redAccent : Colors.white.withOpacity(0.6),
                    size: 22.sp,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
