import 'dart:async';

import 'package:material_ui/material_ui.dart';

/// Calls [onVisible] once, the first time at least [fraction] of [child]
/// is on screen (in the vertical list *and* on the current page of the
/// pager). The classic app started its card animations the same way.
class FirstVisible extends StatefulWidget {
  const FirstVisible({super.key, required this.onVisible, required this.child, this.fraction = 0.5});

  final VoidCallback onVisible;
  final Widget child;
  final double fraction;

  @override
  State<FirstVisible> createState() => _FirstVisibleState();
}

class _FirstVisibleState extends State<FirstVisible> {
  Timer? _timer;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    // Cheap polling instead of wiring into every scrollable on the way up
    // (the module list, the pager); stops as soon as it fires.
    _timer = Timer.periodic(const Duration(milliseconds: 150), (_) => _check());
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (_done || !mounted) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize || !box.attached) return;
    final screen = Offset.zero & MediaQuery.sizeOf(context);
    final rect = box.localToGlobal(Offset.zero) & box.size;
    final seen = rect.intersect(screen);
    if (seen.width <= 0 || seen.height <= 0) return;
    if (seen.height < rect.height * widget.fraction || seen.width < rect.width * 0.9) return;
    _done = true;
    _timer?.cancel();
    widget.onVisible();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
