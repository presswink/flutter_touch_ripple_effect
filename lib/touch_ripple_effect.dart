import 'dart:math' as math;
import 'package:flutter/material.dart';

class TouchFeedback extends StatefulWidget {
  /// user child widget [child]
  final Widget? child;

  /// touch feedback color of widget [rippleColor]
  final Color? rippleColor;

  /// hover background color of TouchFeedback widget [hoverColor]
  final Color? hoverColor;

  /// hover animation duration [hoverDuration]
  final Duration? hoverDuration;

  /// scale factor when hovered [hoverScale]
  final double? hoverScale;

  /// background color of TouchFeedback widget [backgroundColor]
  final Color? backgroundColor;

  /// border radius of TouchFeedback widget [borderRadius]
  final BorderRadius? borderRadius;

  /// feedback animation duration. [feedbackDuration]
  final Duration? feedbackDuration;

  /// user click listener or tap handler. [onTap]
  final void Function()? onTap;

  const TouchFeedback({
    super.key,
    this.child,
    this.rippleColor,
    this.hoverColor,
    this.hoverDuration,
    this.hoverScale,
    this.borderRadius,
    this.backgroundColor,
    this.feedbackDuration,
    this.onTap,
  });

  @override
  State<TouchFeedback> createState() => _TouchFeedbackState();
}

class _TouchFeedbackState extends State<TouchFeedback>
    with SingleTickerProviderStateMixin {
  final GlobalKey _globalKey = GlobalKey();
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;
  Offset _tapOffset = Offset.zero;
  double _maxRadius = 0;
  bool _isHovered = false;

  final Duration _defaultDuration = const Duration(milliseconds: 200);
  final Duration _defaultHoverDuration = const Duration(milliseconds: 150);

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.feedbackDuration ?? _defaultDuration,
    );
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutQuint),
    );
    _opacityAnimation = Tween<double>(begin: 0.3, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        if (mounted) {
          setState(() {});
          _controller.reset();
        }
      }
    });
  }

  @override
  void didUpdateWidget(TouchFeedback oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.feedbackDuration != oldWidget.feedbackDuration) {
      _controller.duration = widget.feedbackDuration ?? _defaultDuration;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    final renderBox =
        _globalKey.currentContext?.findRenderObject() as RenderBox?;
    final size = renderBox?.size ?? Size.zero;
    final lp = details.localPosition;
    _tapOffset = lp;

    final w = size.width;
    final h = size.height;
    final maxDx = math.max(lp.dx, w - lp.dx);
    final maxDy = math.max(lp.dy, h - lp.dy);
    _maxRadius = math.sqrt(maxDx * maxDx + maxDy * maxDy);

    _controller.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    final duration = widget.feedbackDuration ?? _defaultDuration;
    final hoverDur = widget.hoverDuration ?? _defaultHoverDuration;

    final hoverHighlightColor = widget.hoverColor ??
        (widget.rippleColor?.withAlpha(35) ??
            const Color(0x15000000));

    Widget content = Container(
      key: _globalKey,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: widget.borderRadius,
        color: widget.backgroundColor ?? Colors.transparent,
      ),
      child: Stack(
        clipBehavior: Clip.antiAlias,
        textDirection: TextDirection.ltr,
        children: [
          if (widget.child != null)
            widget.child!
          else
            throw Exception("touch ripple effect Child == null"),
          Positioned.fill(
            child: IgnorePointer(
              child: ClipRRect(
                borderRadius: widget.borderRadius ?? BorderRadius.zero,
                child: AnimatedContainer(
                  duration: hoverDur,
                  curve: Curves.easeOut,
                  color: _isHovered ? hoverHighlightColor : Colors.transparent,
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: ClipRRect(
                borderRadius: widget.borderRadius ?? BorderRadius.zero,
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    if (!_controller.isAnimating) {
                      return const SizedBox.shrink();
                    }
                    return Opacity(
                      opacity: _opacityAnimation.value.clamp(0.0, 1.0),
                      child: CustomPaint(
                        painter: RipplePainter(
                          offset: _tapOffset,
                          circleRadius: _maxRadius * _scaleAnimation.value,
                          fillColor: widget.rippleColor,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );

    if (widget.hoverScale != null && widget.hoverScale != 1.0) {
      content = AnimatedScale(
        scale: _isHovered ? widget.hoverScale! : 1.0,
        duration: hoverDur,
        curve: Curves.easeOutCubic,
        child: content,
      );
    }

    return MouseRegion(
      hitTestBehavior: HitTestBehavior.opaque,
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : MouseCursor.defer,
      onEnter: (_) {
        if (!_isHovered) {
          setState(() {
            _isHovered = true;
          });
        }
      },
      onHover: (_) {
        if (!_isHovered) {
          setState(() {
            _isHovered = true;
          });
        }
      },
      onExit: (_) {
        if (_isHovered) {
          setState(() {
            _isHovered = false;
          });
        }
      },
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: _handleTapDown,
        onTap: () {
          if (widget.onTap != null) {
            Future.delayed(duration, () {
              if (mounted) {
                widget.onTap!();
              }
            });
          }
        },
        child: content,
      ),
    );
  }
}

class TouchRippleEffect extends StatefulWidget {
  /// child widget [child]
  final Widget? child;

  /// touch effect color of widget [rippleColor]
  final Color? rippleColor;

  /// hover background color of widget [hoverColor]
  final Color? hoverColor;

  /// hover animation duration [hoverDuration]
  final Duration? hoverDuration;

  /// scale factor when hovered [hoverScale]
  final double? hoverScale;

  /// TouchRippleEffect widget background color [backgroundColor]
  final Color? backgroundColor;

  /// if you have border of child widget then you should apply [borderRadius]
  final BorderRadius? borderRadius;

  /// animation duration of touch effect. [rippleDuration]
  final Duration? rippleDuration;

  /// user click or tap handle [onTap].
  final void Function()? onTap;

  /// Await the animation to complete on [onTap]. Defaults to true.
  final bool awaitAnimation;

  /// TouchRippleEffect widget width size [width]
  final double? width;

  /// TouchRippleEffect widget height size [height]
  final double? height;

  /// [shadow] will add shadow effect to the parent widget
  final List<BoxShadow>? shadow;

  /// [onLongPress] will handle widget long press touch
  final void Function()? onLongPress;

  const TouchRippleEffect({
    super.key,
    this.child,
    this.backgroundColor,
    this.onTap,
    this.awaitAnimation = true,
    this.width,
    this.height,
    this.rippleColor,
    this.hoverColor,
    this.hoverDuration,
    this.hoverScale,
    this.borderRadius,
    this.rippleDuration,
    this.shadow,
    this.onLongPress,
  });

  @override
  State<TouchRippleEffect> createState() => _TouchRippleEffectState();
}

class _TouchRippleEffectState extends State<TouchRippleEffect>
    with
        SingleTickerProviderStateMixin,
        AutomaticKeepAliveClientMixin<TouchRippleEffect> {
  Offset _tapOffset = Offset.zero;
  final GlobalKey _globalKey = GlobalKey();

  Animation<double>? _anim;
  Animation<double>? _fadeAnim;
  late AnimationController _animationController;
  bool _isAnimationCompleted = true;
  double _maxRadius = 0;
  bool _isHovered = false;

  final Duration _defaultDuration = const Duration(milliseconds: 300);
  final Duration _defaultHoverDuration = const Duration(milliseconds: 150);

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: widget.rippleDuration ?? _defaultDuration,
    );
    _animationController.addListener(_update);
  }

  @override
  void didUpdateWidget(TouchRippleEffect oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.rippleDuration != oldWidget.rippleDuration) {
      _animationController.duration =
          widget.rippleDuration ?? _defaultDuration;
    }
  }

  void _update() {
    setState(() {});
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _animate() {
    _anim = Tween<double>(begin: 0, end: _maxRadius).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutQuad,
      ),
    );
    _fadeAnim = Tween<double>(begin: 0.3, end: 0.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
      ),
    );

    _animationController.reset();
    _isAnimationCompleted = false;
    updateKeepAlive();

    _animationController.forward().whenCompleteOrCancel(() {
      if (mounted) {
        setState(() {
          _anim = null;
          _fadeAnim = null;
          _isAnimationCompleted = true;
        });
        _animationController.reset();
        updateKeepAlive();
      }
    });
  }

  void _calculateMaxRadius(Offset lp) {
    _tapOffset = lp;
    final renderBox =
        _globalKey.currentContext?.findRenderObject() as RenderBox?;
    final size = renderBox?.size ?? Size.zero;
    final w = widget.width ?? size.width;
    final h = widget.height ?? size.height;

    final maxDx = math.max(lp.dx, w - lp.dx);
    final maxDy = math.max(lp.dy, h - lp.dy);
    _maxRadius = math.sqrt(maxDx * maxDx + maxDy * maxDy);
  }

  @override
  bool get wantKeepAlive => !_isAnimationCompleted;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final isInteractive = widget.onTap != null || widget.onLongPress != null;
    final hoverDur = widget.hoverDuration ?? _defaultHoverDuration;
    final hoverHighlightColor = widget.hoverColor ??
        (widget.rippleColor?.withAlpha(35) ??
            const Color(0x15000000));

    Widget content = Container(
      width: widget.width,
      height: widget.height,
      key: _globalKey,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? Colors.transparent,
        borderRadius: widget.borderRadius,
        boxShadow: widget.shadow,
      ),
      child: Stack(
        textDirection: TextDirection.ltr,
        children: [
          if (widget.child != null)
            widget.child!
          else
            const SizedBox.shrink(),
          Positioned.fill(
            child: IgnorePointer(
              child: ClipRRect(
                borderRadius: widget.borderRadius ?? BorderRadius.zero,
                child: AnimatedContainer(
                  duration: hoverDur,
                  curve: Curves.easeOut,
                  color: _isHovered ? hoverHighlightColor : Colors.transparent,
                ),
              ),
            ),
          ),
          if (_anim != null)
            Positioned.fill(
              child: IgnorePointer(
                child: ClipRRect(
                  borderRadius: widget.borderRadius ?? BorderRadius.zero,
                  child: Opacity(
                    opacity: _fadeAnim?.value.clamp(0.0, 1.0) ?? 0.3,
                    child: CustomPaint(
                      painter: RipplePainter(
                        offset: _tapOffset,
                        circleRadius: _anim?.value ?? 0,
                        fillColor: widget.rippleColor,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );

    if (widget.hoverScale != null && widget.hoverScale != 1.0) {
      content = AnimatedScale(
        scale: _isHovered ? widget.hoverScale! : 1.0,
        duration: hoverDur,
        curve: Curves.easeOutCubic,
        child: content,
      );
    }

    return MouseRegion(
      hitTestBehavior: HitTestBehavior.opaque,
      cursor: isInteractive ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: (_) {
        if (!_isHovered) {
          setState(() {
            _isHovered = true;
          });
        }
      },
      onHover: (_) {
        if (!_isHovered) {
          setState(() {
            _isHovered = true;
          });
        }
      },
      onExit: (_) {
        if (_isHovered) {
          setState(() {
            _isHovered = false;
          });
        }
      },
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          if (widget.onLongPress == null && widget.onTap != null) {
            if (!widget.awaitAnimation) {
              widget.onTap!();
            } else {
              Future.delayed(
                widget.rippleDuration ?? _defaultDuration,
                () {
                  if (mounted) {
                    widget.onTap!();
                  }
                },
              );
            }
          }
        },
        onTapDown: (details) {
          _calculateMaxRadius(details.localPosition);
          if (widget.onLongPress == null) {
            _animate();
          }
        },
        onLongPressDown: (details) {
          _calculateMaxRadius(details.localPosition);
        },
        onLongPressUp: () {
          if (widget.onTap == null) {
            _animate();
          }
        },
        onLongPress: () {
          if (widget.onTap == null && widget.onLongPress != null) {
            if (!widget.awaitAnimation) {
              widget.onLongPress!();
            } else {
              Future.delayed(
                widget.rippleDuration ?? _defaultDuration,
                () {
                  if (mounted) {
                    widget.onLongPress!();
                  }
                },
              );
            }
          }
        },
        child: content,
      ),
    );
  }
}

class RipplePainter extends CustomPainter {
  /// user tap locations [Offset]
  final Offset? offset;

  /// radius of circle which will be ripple color size [circleRadius]
  final double? circleRadius;

  /// fill color of ripple [fillColor]
  final Color? fillColor;

  RipplePainter({this.offset, this.circleRadius, this.fillColor});

  @override
  void paint(Canvas canvas, Size size) {
    if (circleRadius == null || circleRadius! <= 0 || offset == null) {
      return;
    }
    if (fillColor == null) {
      throw Exception("rippleColor of TouchRippleEffect == null");
    }

    final paint = Paint()
      ..color = fillColor!
      ..isAntiAlias = true;

    canvas.drawCircle(offset!, circleRadius!, paint);
  }

  @override
  bool shouldRepaint(covariant RipplePainter oldDelegate) {
    return oldDelegate.circleRadius != circleRadius ||
        oldDelegate.offset != offset ||
        oldDelegate.fillColor != fillColor;
  }
}
