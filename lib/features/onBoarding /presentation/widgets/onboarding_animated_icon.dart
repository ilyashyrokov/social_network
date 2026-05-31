import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:social_network/core/theme/app_colors.dart';

class OnboardingAnimatedIcon extends StatefulWidget {
  final String assetPath;
  final double size;

  const OnboardingAnimatedIcon({
    super.key,
    required this.assetPath,
    this.size = 100.0,
  });

  @override
  State<OnboardingAnimatedIcon> createState() => _OnboardingAnimatedIconState();
}

class _OnboardingAnimatedIconState extends State<OnboardingAnimatedIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _colorAnimation = TweenSequence<Color?>(
      [
        TweenSequenceItem(
          tween: ColorTween(
            begin: AppColors.grayscale200,
            end: AppColors.grayscale700,
          ),
          weight: 50,
        ),
        TweenSequenceItem(
          tween: ColorTween(
            begin: AppColors.grayscale700,
            end: AppColors.lime250,
          ),
          weight: 50,
        ),
      ],
    ).animate(_controller);

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: SvgPicture.asset(
            widget.assetPath,
            width: widget.size,
            height: widget.size,
            colorFilter: ColorFilter.mode(
              _colorAnimation.value ?? AppColors.grayscale200,
              BlendMode.srcIn,
            ),
          ),
        );
      },
    );
  }
}
