import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../providers/app_state.dart';
import '../data/sample_data.dart';
import '../theme/colors.dart';
import '../models/feed_item.dart';
import '../models/category.dart';
import '../widgets/feed_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final city = SampleData.user.city;

    List<FeedItem> items;
    switch (state.homeTab) {
      case HomeTab.lost: items = SampleData.lostItems.where((i) => i.city == city).toList(); break;
      case HomeTab.found: items = SampleData.foundItems.where((i) => i.city == city).toList(); break;
      case HomeTab.missing: items = SampleData.missingItems.where((i) => i.city == city).toList(); break;
    }

    if (state.activeCat != 'all') items = items.where((i) => i.cat == state.activeCat).toList();
    if (state.activeFilter == ActiveFilter.nearby) items.sort((a, b) => double.parse(a.dist.replaceAll(' km', '')).compareTo(double.parse(b.dist.replaceAll(' km', ''))));
    if (state.activeFilter == ActiveFilter.reward) items = items.where((i) => i.reward > 0).toList();
    if (state.activeFilter == ActiveFilter.verified) items = items.where((i) => i.status == ItemStatus.active).toList();

    final emergencyCount = SampleData.missingItems.where((m) => m.city == city && m.status == ItemStatus.emergency).length;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 100),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _buildHeader(context, state, city, emergencyCount),
            _buildTabs(context, state, city),
            _buildCategories(context, state),
            _buildFilters(context, state),
            _buildFeed(context, state, items),
          ]),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppState state, String city, int emergencyCount) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(children: [
        Row(children: [
          GestureDetector(
            onTap: () => _showCityPicker(context, state),
            child: Row(children: [
              const Icon(Icons.location_on, size: 16, color: AppColors.brand),
              const SizedBox(width: 4),
              Text(city, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink900)),
              const Icon(Icons.keyboard_arrow_down, size: 14, color: AppColors.ink500),
            ]),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () => state.navigateTo(AppScreen.notifications),
            child: Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]), child: Stack(children: [
              const Center(child: Icon(Icons.notifications, color: AppColors.ink700, size: 20)),
              Positioned(top: 8, right: 8, child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.alert, shape: BoxShape.circle))),
            ])),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => _showSos(context),
            child: Container(width: 40, height: 40, decoration: BoxDecoration(gradient: const LinearGradient(colors: [AppColors.alert, AppColors.alertDark]), borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.alert.withOpacity(0.55), blurRadius: 24)]), child: const Icon(Icons.broadcast_on_personal, color: Colors.white, size: 20)),
          ),
        ]),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: () => state.setTab(AppTab.search),
          child: Container(
            height: 48,
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.ink300)),
            child: Row(children: [
              const SizedBox(width: 14),
              const Icon(Icons.search, color: AppColors.ink500, size: 20),
              const SizedBox(width: 8),
              const Text('Search items, locations…', style: TextStyle(fontSize: 14, color: AppColors.ink500)),
              const Spacer(),
              Container(width: 36, height: 36, margin: const EdgeInsets.all(6), decoration: BoxDecoration(color: AppColors.brand, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.tune, color: Colors.white, size: 14)),
            ]),
          ),
        ),
        if (emergencyCount > 0) ...[
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () => state.setHomeTab(HomeTab.missing),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(gradient: const LinearGradient(colors: [AppColors.alert, AppColors.alertDark]), borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: AppColors.alert.withOpacity(0.55), blurRadius: 24)]),
              child: Row(children: [
                Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)), child: const Icon(Icons.warning, color: Colors.white, size: 20)),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('EMERGENCY ALERT', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white.withOpacity(0.9), letterSpacing: 1)),
                  Text('$emergencyCount missing persons reported nearby', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white), overflow: TextOverflow.ellipsis),
                ])),
                const Icon(Icons.chevron_right, color: Colors.white70),
              ]),
            ),
          ),
        ],
      ]),
    );
  }

  Widget _buildTabs(BuildContext context, AppState state, String city) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(children: [
          _tabPill('Lost Items', SampleData.lostItems.where((x) => x.city == city).length, HomeTab.lost, state),
          const SizedBox(width: 8),
          _tabPill('Found Items', SampleData.foundItems.where((x) => x.city == city).length, HomeTab.found, state),
          const SizedBox(width: 8),
          _tabPill('Missing Persons', SampleData.missingItems.where((x) => x.city == city).length, HomeTab.missing, state, showDot: true),
        ]),
      ),
    );
  }

  Widget _tabPill(String label, int count, HomeTab tab, AppState state, {bool showDot = false}) {
    final isActive = state.homeTab == tab;
    return GestureDetector(
      onTap: () => state.setHomeTab(tab),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? AppColors.ink900 : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: isActive ? null : Border.all(color: AppColors.ink300),
          boxShadow: isActive ? [BoxShadow(color: AppColors.ink900.withOpacity(0.5), blurRadius: 14, offset: const Offset(0, 6))] : null,
        ),
        child: Row(children: [
          Text('$label ($count)', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: isActive ? Colors.white : AppColors.ink700)),
          if (showDot) Container(width: 10, height: 10, margin: const EdgeInsets.only(left: 4), decoration: const BoxDecoration(color: AppColors.alert, shape: BoxShape.circle)),
        ]),
      ),
    );
  }

  Widget _buildCategories(BuildContext context, AppState state) {
    final allCats = [Category(id: 'all', label: 'All', iconCode: 'th_large', gradIndex: 1), ...SampleData.categories];
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          const Text('Categories', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.ink900)),
          Text('See all', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.brand)),
        ]),
        const SizedBox(height: 8),
        SizedBox(
          height: 80,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: allCats.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final c = allCats[i];
              final isActive = state.activeCat == c.id;
              final colors = AppColors.gradientColors(c.gradIndex);
              return GestureDetector(
                onTap: () => state.setCat(c.id),
                child: Column(children: [
                  Container(
                    width: 56, height: 56,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: colors),
                      borderRadius: BorderRadius.circular(16),
                      border: isActive ? Border.all(color: AppColors.brand.withOpacity(0.4), width: 3) : null,
                    ),
                    child: Center(child: FaIcon(_catIcon(c.iconCode), size: 20, color: Colors.white)),
                  ),
                  const SizedBox(height: 4),
                  Text(c.label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: isActive ? AppColors.brand : AppColors.ink700)),
                ]),
              );
            },
          ),
        ),
      ]),
    );
  }

  IconData _catIcon(String code) {
    switch (code) {
      case 'mobile_screen': return FontAwesomeIcons.mobileScreen;
      case 'wallet': return FontAwesomeIcons.wallet;
      case 'key': return FontAwesomeIcons.key;
      case 'id_card': return FontAwesomeIcons.idCard;
      case 'bag_shopping': return FontAwesomeIcons.bagShopping;
      case 'paw': return FontAwesomeIcons.paw;
      case 'user': return FontAwesomeIcons.user;
      case 'th_large': return FontAwesomeIcons.thLarge;
      default: return FontAwesomeIcons.box;
    }
  }

  Widget _buildFilters(BuildContext context, AppState state) {
    final filters = [
      (ActiveFilter.recent, FontAwesomeIcons.bolt, 'Recent'),
      (ActiveFilter.nearby, FontAwesomeIcons.locationDot, 'Nearby (5 km)'),
      (ActiveFilter.reward, FontAwesomeIcons.gift, 'With Reward'),
      (ActiveFilter.verified, FontAwesomeIcons.shieldHalved, 'Verified'),
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(children: filters.map((f) {
          final isActive = state.activeFilter == f.$1;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => state.setFilter(f.$1),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: isActive ? AppColors.brand : Colors.white,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: isActive ? AppColors.brand : AppColors.ink300),
                ),
                child: Row(children: [
                  FaIcon(f.$2, size: 12, color: isActive ? Colors.white : AppColors.ink700),
                  const SizedBox(width: 6),
                  Text(f.$3, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: isActive ? Colors.white : AppColors.ink700)),
                ]),
              ),
            ),
          );
        }).toList()),
      ),
    );
  }

  Widget _buildFeed(BuildContext context, AppState state, List<FeedItem> items) {
    final title = state.homeTab == HomeTab.lost ? 'Lost near you' : state.homeTab == HomeTab.found ? 'Found items' : 'Missing persons';
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.ink900)),
          Text('${items.length} results', style: const TextStyle(fontSize: 12, color: AppColors.ink500)),
        ]),
        const SizedBox(height: 12),
        if (items.isEmpty)
          SizedBox(height: 200, child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Icon(Icons.inventory_2_outlined, size: 48, color: AppColors.ink300),
            const SizedBox(height: 12),
            Text('No items in this category yet.', style: TextStyle(fontSize: 13, color: AppColors.ink500)),
          ])))
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 0.62),
            itemCount: items.length,
            itemBuilder: (_, i) => FeedCard(item: items[i], index: i, onTap: () => state.openDetail(items[i].id)),
          ),
      ]),
    );
  }

  void _showCityPicker(BuildContext context, AppState state) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(18),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.ink300, borderRadius: BorderRadius.circular(999)))),
          const SizedBox(height: 14),
          const Text('Choose your city', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.ink900)),
          const SizedBox(height: 4),
          const Text('Posts and alerts shown will be near this city.', style: TextStyle(fontSize: 12, color: AppColors.ink500)),
          const SizedBox(height: 16),
          ...SampleData.cities.map((c) => ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            selected: c == SampleData.user.city,
            selectedTileColor: AppColors.brandLight,
            leading: Icon(Icons.location_on, color: c == SampleData.user.city ? AppColors.brand : AppColors.ink500, size: 20),
            title: Text(c, style: TextStyle(fontWeight: FontWeight.w500, color: c == SampleData.user.city ? AppColors.brand : AppColors.ink900)),
            trailing: c == SampleData.user.city ? const Icon(Icons.check_circle, color: AppColors.brand) : null,
            onTap: () { SampleData.user.city = c; state.notifyListeners(); Navigator.pop(context); },
          )),
        ]),
      ),
    );
  }

  void _showSos(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(18),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.ink300, borderRadius: BorderRadius.circular(999)))),
          const SizedBox(height: 14),
          Container(width: 64, height: 64, decoration: BoxDecoration(color: AppColors.alertLight, borderRadius: BorderRadius.circular(32)), child: const Icon(Icons.broadcast_on_personal, color: AppColors.alert, size: 28)),
          const SizedBox(height: 16),
          const Text('Emergency SOS', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink900)),
          const SizedBox(height: 6),
          const Text('Broadcast your live location to nearby TraceBack users and emergency contacts.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: AppColors.ink500)),
          const SizedBox(height: 20),
          SizedBox(width: double.infinity, child: ElevatedButton(
            onPressed: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('SOS broadcasted within 2 km'), backgroundColor: AppColors.alert)); },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.alert, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), padding: const EdgeInsets.symmetric(vertical: 14)),
            child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.bolt, color: Colors.white), SizedBox(width: 8), Text('Broadcast SOS Now', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white))]),
          )),
          const SizedBox(height: 8),
          SizedBox(width: double.infinity, child: OutlinedButton(onPressed: () => Navigator.pop(context), style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), padding: const EdgeInsets.symmetric(vertical: 14)), child: const Text('Cancel'))),
        ]),
      ),
    );
  }
}
