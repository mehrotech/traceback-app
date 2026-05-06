import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../providers/app_state.dart';
import '../data/sample_data.dart';
import '../theme/colors.dart';
import '../models/feed_item.dart';
import '../widgets/status_pill.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  List<FeedItem> _results = [];

  @override
  void initState() {
    super.initState();
    _results = [...SampleData.lostItems, ...SampleData.foundItems, ...SampleData.missingItems];
  }

  @override
  void dispose() { _searchController.dispose(); super.dispose(); }

  void _runSearch(String q) {
    if (q.isEmpty) {
      setState(() => _results = [...SampleData.lostItems, ...SampleData.foundItems, ...SampleData.missingItems]);
    } else {
      setState(() => _results = [...SampleData.lostItems, ...SampleData.foundItems, ...SampleData.missingItems].where((i) => i.title.toLowerCase().contains(q.toLowerCase()) || i.loc.toLowerCase().contains(q.toLowerCase())).toList());
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final all = [...SampleData.lostItems, ...SampleData.foundItems, ...SampleData.missingItems];
    final recentSearches = ['iPhone 13 Lahore', 'Black wallet', 'Persian cat', 'Missing child', 'CNIC documents'];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 100),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(children: [
                GestureDetector(
                  onTap: () => state.setTab(AppTab.home),
                  child: Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]), child: const Icon(Icons.arrow_back, color: AppColors.ink700, size: 20)),
                ),
                const SizedBox(width: 8),
                Expanded(child: TextField(
                  controller: _searchController,
                  autofocus: true,
                  onChanged: _runSearch,
                  decoration: InputDecoration(hintText: 'Search items, locations…', prefixIcon: const Icon(Icons.search, color: AppColors.ink500), border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.ink300)), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.ink300)), focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.brand, width: 1.5))),
                )),
              ]),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Recent searches', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.ink500, letterSpacing: 1)),
                const SizedBox(height: 8),
                Wrap(spacing: 8, runSpacing: 8, children: recentSearches.map((q) => GestureDetector(
                  onTap: () { _searchController.text = q; _runSearch(q); },
                  child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(999), border: Border.all(color: AppColors.ink300)), child: Row(mainAxisSize: MainAxisSize.min, children: [const Icon(Icons.history, size: 12, color: AppColors.ink500), const SizedBox(width: 6), Text(q, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink700))])),
                )).toList()),
                const SizedBox(height: 20),
                const Text('Trending', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.ink500, letterSpacing: 1)),
                const SizedBox(height: 8),
                ...all.take(4).map((it) => GestureDetector(
                  onTap: () => state.openDetail(it.id),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
                    child: Row(children: [
                      Container(width: 48, height: 48, decoration: BoxDecoration(gradient: LinearGradient(colors: AppColors.gradientColors(it.gradIndex)), borderRadius: BorderRadius.circular(12)), child: Center(child: FaIcon(_getIcon(it.iconCode), size: 18, color: Colors.white))),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(it.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink900), overflow: TextOverflow.ellipsis),
                        Text('${it.loc} · ${it.dist}', style: const TextStyle(fontSize: 11, color: AppColors.ink500), overflow: TextOverflow.ellipsis),
                      ])),
                      StatusPill(item: it),
                    ]),
                  ),
                )),
                if (_searchController.text.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text('${_results.length} results for "${_searchController.text}"', style: const TextStyle(fontSize: 12, color: AppColors.ink500)),
                  const SizedBox(height: 12),
                  ..._results.take(5).map((it) => GestureDetector(
                    onTap: () => state.openDetail(it.id),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
                      child: Row(children: [
                        Container(width: 48, height: 48, decoration: BoxDecoration(gradient: LinearGradient(colors: AppColors.gradientColors(it.gradIndex)), borderRadius: BorderRadius.circular(12)), child: Center(child: FaIcon(_getIcon(it.iconCode), size: 18, color: Colors.white))),
                        const SizedBox(width: 12),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(it.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink900), overflow: TextOverflow.ellipsis),
                          Text('${it.loc} · ${it.dist}', style: const TextStyle(fontSize: 11, color: AppColors.ink500), overflow: TextOverflow.ellipsis),
                        ])),
                      ]),
                    ),
                  )),
                ],
              ]),
            ),
          ]),
        ),
      ),
    );
  }

  IconData _getIcon(String code) {
    switch (code) {
      case 'mobile_screen': return FontAwesomeIcons.mobileScreen;
      case 'wallet': return FontAwesomeIcons.wallet;
      case 'key': return FontAwesomeIcons.key;
      case 'id_card': return FontAwesomeIcons.idCard;
      case 'bag_shopping': return FontAwesomeIcons.bagShopping;
      case 'paw': return FontAwesomeIcons.paw;
      case 'user': return FontAwesomeIcons.user;
      default: return FontAwesomeIcons.box;
    }
  }
}
