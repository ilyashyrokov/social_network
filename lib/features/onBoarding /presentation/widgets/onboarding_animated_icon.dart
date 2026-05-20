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
  late Animation<double> _scaleAnimation;
  late Animation<double> _fillAnimation;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(
          begin: 1.0,
          end: 1.2,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 20,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.2,
          end: 1.2,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: 60,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.2,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: 20,
      ),
      TweenSequenceItem(tween: ConstantTween<double>(1.0), weight: 40),
    ]).animate(_controller);

    _fillAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.33, 0.66)),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _colorAnimation = TweenSequence<Color?>([
      TweenSequenceItem(
        tween: ColorTween(
          begin: AppColors.grayscale200,
          end: AppColors.grayscale800,
        ),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: ConstantTween<Color?>(AppColors.lime100),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: ColorTween(
          begin: AppColors.lime100,
          end: AppColors.grayscale200,
        ),
        weight: 50,
      ),
    ]).animate(_controller);
    _controller.repeat();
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
        final progress = _controller.value;
        const double t1 = 1 / 3;
        const double t2 = 2 / 3;

        Widget currentIcon;

        if (progress >= t1 && progress <= t2) {
          currentIcon = CustomPaint(
            size: Size(widget.size, widget.size),
            painter: _ContourFillerPainter(
              progress: _fillAnimation.value,
              baseColor: AppColors.grayscale800,
              fillColor: AppColors.lime100,
            ),
          );
        } else {
          currentIcon = SvgPicture.asset(
            widget.assetPath,
            width: widget.size,
            height: widget.size,
            colorFilter: ColorFilter.mode(
              _colorAnimation.value ?? AppColors.grayscale100,
              BlendMode.srcIn,
            ),
          );
        }

        return Transform.scale(
          scale: _scaleAnimation.value,
          child: currentIcon,
        );
      },
    );
  }
}

class _ContourFillerPainter extends CustomPainter {
  final double progress;
  final Color baseColor;
  final Color fillColor;

  _ContourFillerPainter({
    required this.progress,
    required this.baseColor,
    required this.fillColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double s = size.width / 119.0;
    final path = Path();

    path.moveTo(119 * s, 59.07 * s);
    path.cubicTo(
      119 * s,
      53.1948 * s,
      114.681 * s,
      49.7014 * s,
      111.483 * s,
      47.0019 * s,
    );
    path.cubicTo(
      111.003 * s,
      46.6844 * s,
      110.363 * s,
      46.0492 * s,
      109.883 * s,
      45.5728 * s,
    );
    path.cubicTo(
      110.043 * s,
      44.9377 * s,
      110.363 * s,
      43.9849 * s,
      110.683 * s,
      43.3498 * s,
    );
    path.cubicTo(
      111.962 * s,
      39.5388 * s,
      113.882 * s,
      34.4575 * s,
      111.003 * s,
      29.535 * s,
    );
    path.cubicTo(
      108.124 * s,
      24.6125 * s,
      102.685 * s,
      23.6598 * s,
      98.6868 * s,
      22.8658 * s,
    );
    path.cubicTo(
      98.047 * s,
      22.707 * s,
      97.0874 * s,
      22.5482 * s,
      96.2876 * s,
      22.3894 * s,
    );
    path.cubicTo(
      96.1277 * s,
      21.7543 * s,
      95.9678 * s,
      20.8015 * s,
      95.9678 * s,
      20.1664 * s,
    );
    path.cubicTo(
      95.168 * s,
      16.1966 * s,
      94.2083 * s,
      10.7977 * s,
      89.25 * s,
      7.93952 * s,
    );
    path.cubicTo(
      84.2917 * s,
      5.08129 * s,
      79.1734 * s,
      6.82799 * s,
      75.3347 * s,
      8.2571 * s,
    );
    path.cubicTo(
      74.6949 * s,
      8.57468 * s,
      73.7352 * s,
      8.89227 * s,
      72.9355 * s,
      9.05105 * s,
    );
    path.cubicTo(
      72.4556 * s,
      8.57468 * s,
      71.9758 * s,
      7.78073 * s,
      71.496 * s,
      7.30436 * s,
    );
    path.cubicTo(68.9368 * s, 4.28734 * s, 65.2581 * s, 0 * s, 59.5 * s, 0 * s);
    path.cubicTo(
      53.582 * s,
      0 * s,
      50.0632 * s,
      4.28734 * s,
      47.3441 * s,
      7.30436 * s,
    );
    path.cubicTo(
      47.0242 * s,
      7.78073 * s,
      46.3844 * s,
      8.57468 * s,
      45.9046 * s,
      9.05105 * s,
    );
    path.cubicTo(
      45.2648 * s,
      8.89227 * s,
      44.3051 * s,
      8.57468 * s,
      43.6653 * s,
      8.2571 * s,
    );
    path.cubicTo(
      39.8266 * s,
      6.82799 * s,
      34.5484 * s,
      5.08129 * s,
      29.75 * s,
      7.93952 * s,
    );
    path.cubicTo(
      24.6317 * s,
      10.7977 * s,
      23.672 * s,
      16.1966 * s,
      23.0323 * s,
      20.1664 * s,
    );
    path.cubicTo(
      22.8723 * s,
      20.8015 * s,
      22.7124 * s,
      21.7543 * s,
      22.5524 * s,
      22.3894 * s,
    );
    path.cubicTo(
      21.9126 * s,
      22.5482 * s,
      20.953 * s,
      22.707 * s,
      20.3132 * s,
      22.8658 * s,
    );
    path.cubicTo(
      16.3145 * s,
      23.6598 * s,
      10.7164 * s,
      24.6125 * s,
      7.83736 * s,
      29.535 * s,
    );
    path.cubicTo(
      4.95833 * s,
      34.4575 * s,
      6.87769 * s,
      39.5388 * s,
      8.31721 * s,
      43.3498 * s,
    );
    path.lineTo(9.11693 * s, 45.5728 * s);
    path.lineTo(7.35752 * s, 47.0019 * s);
    path.cubicTo(4.1586 * s, 49.7014 * s, 0 * s, 53.1948 * s, 0 * s, 59.07 * s);
    path.cubicTo(
      0 * s,
      64.7865 * s,
      4.1586 * s,
      68.4386 * s,
      7.35752 * s,
      70.9793 * s,
    );
    path.lineTo(9.11693 * s, 72.5672 * s);
    path.lineTo(8.31721 * s, 74.7902 * s);
    path.cubicTo(
      6.87769 * s,
      78.6012 * s,
      4.95833 * s,
      83.6825 * s,
      7.83736 * s,
      88.605 * s,
    );
    path.cubicTo(
      10.7164 * s,
      93.5275 * s,
      16.3145 * s,
      94.4802 * s,
      20.3132 * s,
      95.2742 * s,
    );
    path.lineTo(22.5524 * s, 95.7506 * s);
    path.lineTo(23.0323 * s, 97.9736 * s);
    path.cubicTo(
      23.672 * s,
      101.943 * s,
      24.6317 * s,
      107.342 * s,
      29.75 * s,
      110.2 * s,
    );
    path.cubicTo(
      34.5484 * s,
      113.059 * s,
      39.8266 * s,
      111.153 * s,
      43.6653 * s,
      109.883 * s,
    );
    path.lineTo(45.9046 * s, 109.089 * s);
    path.lineTo(47.3441 * s, 110.836 * s);
    path.cubicTo(
      50.0632 * s,
      113.853 * s,
      53.582 * s,
      118.14 * s,
      59.5 * s,
      118.14 * s,
    );
    path.cubicTo(
      65.2581 * s,
      118.14 * s,
      68.9368 * s,
      113.853 * s,
      71.496 * s,
      110.836 * s,
    );
    path.lineTo(72.9355 * s, 109.089 * s);
    path.lineTo(75.3347 * s, 109.883 * s);
    path.cubicTo(
      79.1734 * s,
      111.153 * s,
      84.2917 * s,
      113.059 * s,
      89.25 * s,
      110.2 * s,
    );
    path.cubicTo(
      94.2083 * s,
      107.342 * s,
      95.168 * s,
      101.943 * s,
      95.9678 * s,
      97.9736 * s,
    );
    path.lineTo(96.2876 * s, 95.7506 * s);
    path.lineTo(98.6868 * s, 95.2742 * s);
    path.cubicTo(
      102.685 * s,
      94.4802 * s,
      108.124 * s,
      93.5275 * s,
      111.003 * s,
      88.605 * s,
    );
    path.cubicTo(
      113.882 * s,
      83.6825 * s,
      111.962 * s,
      78.6012 * s,
      110.683 * s,
      74.7902 * s,
    );
    path.lineTo(109.883 * s, 72.5672 * s);
    path.lineTo(111.483 * s, 70.9793 * s);
    path.cubicTo(
      114.681 * s,
      68.4386 * s,
      119 * s,
      64.7865 * s,
      119 * s,
      59.07 * s,
    );
    path.close();

    // Внутреннее отверстие (чтобы получить кольцо)
    path.moveTo(101.886 * s, 59.7052 * s);
    path.cubicTo(
      99.3266 * s,
      61.7694 * s,
      96.1277 * s,
      64.4689 * s,
      95.0081 * s,
      68.5974 * s,
    );
    path.cubicTo(
      93.8884 * s,
      72.726 * s,
      95.328 * s,
      76.6957 * s,
      96.4476 * s,
      79.8715 * s,
    );
    path.lineTo(96.7675 * s, 80.5067 * s);
    path.lineTo(96.1277 * s, 80.5067 * s);
    path.cubicTo(
      92.7688 * s,
      81.1419 * s,
      88.6102 * s,
      81.9358 * s,
      85.5712 * s,
      84.9528 * s,
    );
    path.cubicTo(
      82.3723 * s,
      87.9698 * s,
      81.7325 * s,
      92.0984 * s,
      81.0927 * s,
      95.433 * s,
    );
    path.lineTo(80.9328 * s, 96.0681 * s);
    path.lineTo(80.4529 * s, 95.9094 * s);
    path.cubicTo(
      77.254 * s,
      94.639 * s,
      73.2554 * s,
      93.2099 * s,
      68.9368 * s,
      94.3214 * s,
    );
    path.cubicTo(
      64.9382 * s,
      95.433 * s,
      62.2191 * s,
      98.6088 * s,
      59.9798 * s,
      101.149 * s,
    );
    path.lineTo(59.5 * s, 101.943 * s);
    path.lineTo(58.8602 * s, 101.149 * s);
    path.cubicTo(
      56.7809 * s,
      98.6088 * s,
      54.0618 * s,
      95.433 * s,
      49.9032 * s,
      94.3214 * s,
    );
    path.cubicTo(
      48.9436 * s,
      94.1627 * s,
      47.8239 * s,
      94.0039 * s,
      46.7043 * s,
      94.0039 * s,
    );
    path.cubicTo(
      43.6653 * s,
      94.0039 * s,
      40.9462 * s,
      94.9566 * s,
      38.547 * s,
      95.9094 * s,
    );
    path.lineTo(37.9073 * s, 96.0681 * s);
    path.lineTo(37.7473 * s, 95.433 * s);
    path.cubicTo(
      37.2675 * s,
      92.0984 * s,
      36.4677 * s,
      87.9698 * s,
      33.4288 * s,
      84.9528 * s,
    );
    path.cubicTo(
      30.3898 * s,
      81.9358 * s,
      26.2312 * s,
      81.1419 * s,
      22.8723 * s,
      80.5067 * s,
    );
    path.lineTo(22.2325 * s, 80.5067 * s);
    path.lineTo(22.3925 * s, 79.8715 * s);
    path.cubicTo(
      23.5121 * s,
      76.6957 * s,
      24.9516 * s,
      72.726 * s,
      23.832 * s,
      68.5974 * s,
    );
    path.cubicTo(
      22.7124 * s,
      64.4689 * s,
      19.5134 * s,
      61.7694 * s,
      16.9543 * s,
      59.7052 * s,
    );
    path.lineTo(16.3145 * s, 59.07 * s);
    path.lineTo(16.9543 * s, 58.4348 * s);
    path.cubicTo(
      19.5134 * s,
      56.3706 * s,
      22.7124 * s,
      53.6711 * s,
      23.832 * s,
      49.5426 * s,
    );
    path.cubicTo(
      24.9516 * s,
      45.414 * s,
      23.5121 * s,
      41.4443 * s,
      22.3925 * s,
      38.2685 * s,
    );
    path.lineTo(22.2325 * s, 37.6333 * s);
    path.lineTo(22.8723 * s, 37.4745 * s);
    path.cubicTo(
      26.2312 * s,
      36.9981 * s,
      30.3898 * s,
      36.2042 * s,
      33.4288 * s,
      33.1872 * s,
    );
    path.cubicTo(
      36.4677 * s,
      30.1702 * s,
      37.2675 * s,
      26.0416 * s,
      37.7473 * s,
      22.707 * s,
    );
    path.lineTo(37.9073 * s, 22.0719 * s);
    path.lineTo(38.547 * s, 22.2306 * s);
    path.cubicTo(
      41.746 * s,
      23.3422 * s,
      45.7446 * s,
      24.9301 * s,
      49.9032 * s,
      23.6598 * s,
    );
    path.cubicTo(
      54.0618 * s,
      22.707 * s,
      56.7809 * s,
      19.5312 * s,
      58.8602 * s,
      16.8318 * s,
    );
    path.lineTo(59.5 * s, 16.1966 * s);
    path.lineTo(59.9798 * s, 16.8318 * s);
    path.cubicTo(
      62.2191 * s,
      19.5312 * s,
      64.9382 * s,
      22.707 * s,
      68.9368 * s,
      23.6598 * s,
    );
    path.cubicTo(
      73.2554 * s,
      24.7713 * s,
      77.254 * s,
      23.3422 * s,
      80.4529 * s,
      22.2306 * s,
    );
    path.lineTo(80.9328 * s, 22.0719 * s);
    path.lineTo(81.0927 * s, 22.707 * s);
    path.cubicTo(
      81.7325 * s,
      26.0416 * s,
      82.3723 * s,
      30.1702 * s,
      85.5712 * s,
      33.1872 * s,
    );
    path.cubicTo(
      88.6102 * s,
      36.2042 * s,
      92.7688 * s,
      36.9981 * s,
      96.1277 * s,
      37.4745 * s,
    );
    path.lineTo(96.7675 * s, 37.6333 * s);
    path.lineTo(96.4476 * s, 38.2685 * s);
    path.cubicTo(
      95.328 * s,
      41.4443 * s,
      93.8884 * s,
      45.414 * s,
      95.0081 * s,
      49.5426 * s,
    );
    path.cubicTo(
      96.1277 * s,
      53.6711 * s,
      99.3266 * s,
      56.3706 * s,
      101.886 * s,
      58.4348 * s,
    );
    path.close();

    final paintBase = Paint()
      ..color = baseColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(path, paintBase);

    if (progress > 0) {
      final paintFill = Paint()
        ..color = fillColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = progress * 17.0 * s
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;

      canvas.save();
      canvas.clipPath(path);
      canvas.drawPath(path, paintFill);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ContourFillerPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
