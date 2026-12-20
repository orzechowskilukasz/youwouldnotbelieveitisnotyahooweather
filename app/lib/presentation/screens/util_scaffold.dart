import 'package:material_ui/material_ui.dart';

import '../style.dart';

/// Dark "utility" screen used by settings, edit locations etc.
class UtilScaffold extends StatelessWidget {
  const UtilScaffold({super.key, required this.title, required this.body});
  final String title;
  final Widget body;

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: S.utilBg,
        appBar: AppBar(
          backgroundColor: S.utilBar,
          foregroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          // Flush with the back arrow; indented when there is none.
          titleSpacing: (ModalRoute.of(context)?.canPop ?? false) ? 0 : 16,
          title: Text(title, style: S.lg().copyWith(fontSize: 20)),
        ),
        body: body,
      );
}

/// Row with the 1dp separator used across the settings lists.
class UtilRow extends StatelessWidget {
  const UtilRow({super.key, required this.child, this.onTap, this.height = 56});
  final Widget child;
  final VoidCallback? onTap;
  final double height;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        child: Container(
          constraints: BoxConstraints(minHeight: height),
          margin: const EdgeInsets.symmetric(horizontal: 12),
          padding: const EdgeInsets.symmetric(horizontal: 4),
          decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFF3A3A3B)))),
          alignment: Alignment.centerLeft,
          child: child,
        ),
      );
}
