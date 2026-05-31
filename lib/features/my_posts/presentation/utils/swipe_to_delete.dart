import 'package:flutter/material.dart';
import 'package:social_network/features/my_posts/presentation/widgets/delete_swipe_button.dart';

class SwipeToDelete extends StatefulWidget {
  final Widget child;
  final VoidCallback? onDelete;

  const SwipeToDelete({super.key, required this.child, this.onDelete});

  @override
  State<SwipeToDelete> createState() => _SwipeToDeleteState();
}

class _SwipeToDeleteState extends State<SwipeToDelete>
    with SingleTickerProviderStateMixin {
  double _dragOffset = 0;
  final double _maxDragOffset = -80.0;

  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _animation = _animationController.drive(Tween<double>(begin: 0, end: 0));
    _animationController.addListener(() {
      setState(() {
        _dragOffset = _animation.value;
      });
    });
  }

  void _runAnimation(double targetOffset, {VoidCallback? onComplete}) {
    _animation = _animationController.drive(
      Tween<double>(begin: _dragOffset, end: targetOffset),
    );
    
    if (onComplete != null) {
      late AnimationStatusListener listener;
      listener = (status) {
        if (status == AnimationStatus.completed) {
          onComplete();
          _animationController.removeStatusListener(listener);
        }
      };
      _animationController.addStatusListener(listener);
    }
    
    _animationController.forward(from: 0);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final deleteThreshold = -screenWidth * 0.7;

    return Stack(
      children: [
        DeleteSwipeButton(onTap: () {
          _runAnimation(0); // Закрываем свайп при нажатии
          widget.onDelete?.call();
        }),
        GestureDetector(
          onHorizontalDragUpdate: (details) {
            setState(() {
              _dragOffset += details.delta.dx;
              if (_dragOffset > 0) _dragOffset = 0;
            });
          },
          onHorizontalDragEnd: (details) {
            if (_dragOffset < deleteThreshold) {
              _runAnimation(-screenWidth, onComplete: widget.onDelete);
            } else if (_dragOffset < _maxDragOffset / 2) {
              _runAnimation(_maxDragOffset);
            } else {
              _runAnimation(0);
            }
          },
          child: Transform.translate(
            offset: Offset(_dragOffset, 0),
            child: widget.child,
          ),
        ),
      ],
    );
  }
}
