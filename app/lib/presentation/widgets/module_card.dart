import 'package:material_ui/material_ui.dart';

import '../style.dart';
import 'lines.dart';

/// `WeatherModule` style: translucent black panel, 2dp corners, 12dp
/// padding, a 19sp title, a solid line, and the grip on reorderable ones.
class ModuleCard extends StatelessWidget {
  const ModuleCard({
    super.key,
    required this.title,
    required this.child,
    this.grip = true,
    this.padding = const EdgeInsets.all(S.padSm),
    this.titleSemantics,
  });

  final String title;
  final Widget child;
  final bool grip;
  final EdgeInsets padding;
  final String? titleSemantics;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(S.sideMargin, 0, S.sideMargin, S.moduleGap),
      decoration: BoxDecoration(color: S.moduleBg, borderRadius: BorderRadius.circular(2)),
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(title, style: S.lg(), semanticsLabel: titleSemantics)),
              if (grip) const Grip(),
            ],
          ),
          const SolidLine(),
          child,
        ],
      ),
    );
  }
}
