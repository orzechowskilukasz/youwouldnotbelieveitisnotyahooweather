import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/location.dart';
import '../providers/providers.dart';
import '../style.dart';
import '../../l10n/l10n.dart';

/// "Podaj miasto/kod pocztowy" city search. Pops with the chosen [Place].
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _ctrl = TextEditingController();
  Timer? _debounce;
  List<Place> _results = const [];
  bool _loading = false;
  String? _error;
  int _seq = 0;

  @override
  void dispose() {
    _debounce?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  void _onChanged(String q) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () => _search(q));
  }

  Future<void> _search(String q) async {
    final my = ++_seq;
    if (q.trim().length < 2) {
      setState(() => _results = const []);
      return;
    }
    setState(() => _loading = true);
    try {
      final r = await ref.read(geocodingApiProvider).search(q.trim());
      if (!mounted || my != _seq) return;
      setState(() {
        _results = r;
        _error = null;
        _loading = false;
      });
    } catch (e) {
      if (!mounted || my != _seq) return;
      setState(() {
        _error = l10n.noConnection;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: S.utilBg,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
              child: Container(
                height: 48,
                decoration: BoxDecoration(border: Border.all(color: const Color(0xFF8A8A8A)), borderRadius: BorderRadius.circular(3)),
                child: Row(
                  children: [
                    const SizedBox(width: 14),
                    Expanded(
                      child: TextField(
                        controller: _ctrl,
                        autofocus: true,
                        onChanged: _onChanged,
                        textInputAction: TextInputAction.search,
                        onSubmitted: _search,
                        cursorColor: Colors.white,
                        style: S.md().copyWith(fontSize: 16),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Podaj miasto/kod pocztowy',
                          hintStyle: S.md(color: const Color(0xFF9A9A9A)).copyWith(fontSize: 16),
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.close,
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
            ),
            if (_loading) const LinearProgressIndicator(minHeight: 2, color: S.toggleBlue, backgroundColor: Colors.transparent),
            if (_error != null) Padding(padding: const EdgeInsets.all(16), child: Text(_error!, style: S.md())),
            Expanded(
              child: ListView.builder(
                itemCount: _results.length,
                itemBuilder: (_, i) => InkWell(
                  onTap: () => Navigator.of(context).pop(_results[i]),
                  child: Container(
                    height: 46,
                    margin: const EdgeInsets.symmetric(horizontal: 30),
                    alignment: Alignment.centerLeft,
                    decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFF3A3A3B)))),
                    child: Text(_results[i].searchLabel, style: S.md().copyWith(fontSize: 15), overflow: TextOverflow.ellipsis),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
