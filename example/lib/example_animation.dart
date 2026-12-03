import 'package:flutter/material.dart';

/// Tapping a gallery row moves all examples in that row toward the other endpoint.
class ExampleAnimationRow extends StatefulWidget {
  final Widget? heading;
  final Widget child;
  const ExampleAnimationRow({super.key, this.heading, required this.child});

  static const duration = Duration(milliseconds: 1000);
  static const curve = Curves.easeInOut;

  static Animation<double> of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_RowAnimation>()?.animation ??
      kAlwaysDismissedAnimation;

  @override
  State<ExampleAnimationRow> createState() => _ExampleAnimationRowState();
}

class _ExampleAnimationRowState extends State<ExampleAnimationRow>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final CurvedAnimation _animation;

  @override
  void initState() {
    super.initState();
    // The list retires offscreen rows. Restore their last selected endpoint.
    final expanded = PageStorage.maybeOf(context)?.readState(context) == true;
    _controller = AnimationController(
        vsync: this,
        duration: ExampleAnimationRow.duration,
        value: expanded ? 1 : 0);
    _animation =
        CurvedAnimation(parent: _controller, curve: ExampleAnimationRow.curve);
  }

  void _toggle() {
    final expand = !_controller.isForwardOrCompleted;
    PageStorage.maybeOf(context)?.writeState(context, expand);
    if (expand) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  void dispose() {
    _animation.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final body = Semantics(
      button: true,
      hint: 'Animate this row',
      child: InkWell(
        onTap: _toggle,
        child: _RowAnimation(animation: _animation, child: widget.child),
      ),
    );
    final heading = widget.heading;
    if (heading == null) return body;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Stack(children: [
        // The title stays a heading. Its surrounding whitespace belongs to
        // the same row as the examples immediately below it.
        Positioned.fill(
            child: InkWell(
          onTap: _toggle,
          canRequestFocus: false,
          excludeFromSemantics: true,
        )),
        heading,
      ]),
      body,
    ]);
  }
}

class _RowAnimation extends InheritedWidget {
  final Animation<double> animation;
  const _RowAnimation({required this.animation, required super.child});

  @override
  bool updateShouldNotify(_RowAnimation oldWidget) =>
      animation != oldWidget.animation;
}
