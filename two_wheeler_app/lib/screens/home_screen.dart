import 'package:flutter/material.dart';
import 'dart:math';
import '../data/bike_data.dart';
import '../data/bike_model.dart';
import '../widgets/bike_card.dart';
import '../widgets/brand_tile.dart';
import '../widgets/featured_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _search = TextEditingController();
  String _type = 'All Types';
  String _sort = 'Name A→Z';
  String? _activeBrand;
  List<Bike> _featured = [];

  final List<String> _types = ['All Types', 'Cruiser', 'Scooter', 'Sport', 'Commuter'];
  final List<String> _sorts = ['Name A→Z', 'Name Z→A', 'Price ↑', 'Price ↓'];

  @override
  void initState() {
    super.initState();
    final shuffled = [...bikes]..shuffle(Random());
    _featured = shuffled.take(5).toList();
  }

  List<Bike> get _filtered {
    final q = _search.text.toLowerCase();
    List<Bike> result = bikes.where((b) {
      final matchSearch = b.name.toLowerCase().contains(q) ||
          b.brand.toLowerCase().contains(q);
      final matchType = _type == 'All Types' || b.type == _type;
      final matchBrand = _activeBrand == null || b.brand == _activeBrand;
      return matchSearch && matchType && matchBrand;
    }).toList();

    result.sort((a, b) {
      switch (_sort) {
        case 'Name A→Z': return a.name.compareTo(b.name);
        case 'Name Z→A': return b.name.compareTo(a.name);
        case 'Price ↑':
          return _parsePrice(a.price).compareTo(_parsePrice(b.price));
        case 'Price ↓':
          return _parsePrice(b.price).compareTo(_parsePrice(a.price));
        default: return 0;
      }
    });
    return result;
  }

  int _parsePrice(String p) =>
      int.tryParse(p.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

  bool get _isSearching =>
      _search.text.isNotEmpty || _type != 'All Types' || _activeBrand != null;

  void _reset() {
    setState(() {
      _search.clear();
      _type = 'All Types';
      _sort = 'Name A→Z';
      _activeBrand = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;
    final brands = bikes.map((b) => b.brand).toSet().toList();

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  if (!_isSearching) ...[
                    SliverToBoxAdapter(child: _buildFeatured()),
                    SliverToBoxAdapter(child: _buildBrands(brands)),
                  ],
                  SliverToBoxAdapter(child: _buildSectionHeader(filtered.length)),
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(14, 0, 14, 24),
                    sliver: filtered.isEmpty
                        ? SliverToBoxAdapter(child: _buildEmpty())
                        : SliverGrid(
                            delegate: SliverChildBuilderDelegate(
                              (ctx, i) => BikeCard(
                                bike: filtered[i],
                                onTap: () => _openDetail(filtered[i]),
                              ),
                              childCount: filtered.length,
                            ),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 0.52,
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      color: const Color(0xFF111111),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Color(0xFFFF6A00), Color(0xFFEE0979)],
            ).createShader(bounds),
            child: const Text(
              '🏍️ Two Wheeler Explorer',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _search,
                  onChanged: (_) => setState(() {}),
                  style: const TextStyle(fontSize: 13, color: Colors.white),
                  decoration: InputDecoration(
                    hintText: '🔍 Search bike or brand...',
                    hintStyle: const TextStyle(
                        color: Color(0xFF555555), fontSize: 13),
                    filled: true,
                    fillColor: const Color(0xFF1A1A1A),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          const BorderSide(color: Color(0xFF222222)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          const BorderSide(color: Color(0xFF222222)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          const BorderSide(color: Color(0xFFFF6A00)),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _buildDropdown(
                  _types, _type, (v) => setState(() => _type = v!)),
            ],
          ),
          const SizedBox(height: 8),
          _buildDropdown(
              _sorts, _sort, (v) => setState(() => _sort = v!),
              full: true),
        ],
      ),
    );
  }

  Widget _buildDropdown(
      List<String> items, String value, ValueChanged<String?> onChange,
      {bool full = false}) {
    return Container(
      width: full ? double.infinity : null,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF222222)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: full,
          dropdownColor: const Color(0xFF1A1A1A),
          style: const TextStyle(color: Colors.white, fontSize: 12),
          icon: const Icon(Icons.keyboard_arrow_down,
              color: Color(0xFF666666), size: 16),
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChange,
        ),
      ),
    );
  }

  Widget _buildFeatured() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('🔥 FEATURED BIKES TODAY',
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFFF6A00),
                      letterSpacing: 1)),
              SizedBox(height: 2),
              Text('Randomly picked for you',
                  style: TextStyle(
                      fontSize: 11, color: Color(0xFF555555))),
            ],
          ),
        ),
        SizedBox(
          height: 230,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
            itemCount: _featured.length,
            itemBuilder: (ctx, i) => Padding(
              padding: const EdgeInsets.only(right: 12),
              child: FeaturedCard(
                  bike: _featured[i],
                  onTap: () => _openDetail(_featured[i])),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBrands(List<String> brands) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 14, 16, 10),
          child: Text('BROWSE BY BRAND',
              style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF666666),
                  letterSpacing: 1.5)),
        ),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
            itemCount: brands.length,
            itemBuilder: (ctx, i) => Padding(
              padding: const EdgeInsets.only(right: 10),
              child: BrandTile(
                brand: brands[i],
                color: bikes
                    .firstWhere((b) => b.brand == brands[i])
                    .color,
                count: bikes.where((b) => b.brand == brands[i]).length,
                isActive: _activeBrand == brands[i],
                onTap: () => setState(() {
                  _activeBrand =
                      _activeBrand == brands[i] ? null : brands[i];
                }),
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
      ],
    );
  }

  Widget _buildSectionHeader(int count) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            _activeBrand != null
                ? '🏷️ $_activeBrand Bikes'
                : _isSearching
                    ? '🔍 Search Results'
                    : 'All Bikes',
            style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.w700),
          ),
          Row(
            children: [
              Text('$count bike${count != 1 ? "s" : ""}',
                  style: const TextStyle(
                      fontSize: 11, color: Color(0xFF555555))),
              if (_isSearching) ...[
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: _reset,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: const Color(0xFFFF6A00)),
                      borderRadius: BorderRadius.circular(20),
                      color: const Color(0xFFFF6A00)
                          .withValues(alpha: 0.1),
                    ),
                    child: const Text('✕ Clear',
                        style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFFFF6A00),
                            fontWeight: FontWeight.w600)),
                  ),
                ),
              ]
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(48),
        child: Text('🚫 No bikes found.',
            style: TextStyle(
                color: Color(0xFF444444), fontSize: 14)),
      ),
    );
  }

  void _openDetail(Bike bike) {
    Navigator.push(context,
        MaterialPageRoute(builder: (_) => DetailScreen(bike: bike)));
  }
}
