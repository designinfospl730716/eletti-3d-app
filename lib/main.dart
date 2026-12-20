import 'dart:math' as math;

import 'package:flutter/material.dart';

void main() => runApp(const ElettiApp());

/// Brand Color Palette — Italian Minimalist Light Theme
class ElettiColors {
  static const ivory = Color(0xFFFAF8F4);
  static const paper = Color(0xFFF2EDE5);
  static const card = Color(0xFFFFFDF9);
  static const ink = Color(0xFF24221F);
  static const muted = Color(0xFF817B72);
  static const gold = Color(0xFFB38B55);
  static const line = Color(0xFFE8E0D5);
  static const darkButton = Color(0xFF292723);
}

class CountryRegion {
  final String code;
  final String flag;
  final String country;
  final String currency;
  final double rateFromAed;
  final int decimals;
  final double freeShippingThresholdAed;
  final double shippingFeeAed;
  final String sampleAddress;

  const CountryRegion({
    required this.code,
    required this.flag,
    required this.country,
    required this.currency,
    required this.rateFromAed,
    required this.decimals,
    required this.freeShippingThresholdAed,
    required this.shippingFeeAed,
    required this.sampleAddress,
  });

  String format(double aedAmount) {
    final converted = aedAmount * rateFromAed;
    if (decimals == 0) return '$currency ${converted.round()}';
    return '$currency ${converted.toStringAsFixed(decimals)}';
  }
}

const supportedRegions = <CountryRegion>[
  CountryRegion(
    code: 'AE',
    flag: '🇦🇪',
    country: 'United Arab Emirates',
    currency: 'AED',
    rateFromAed: 1.0,
    decimals: 2,
    freeShippingThresholdAed: 250,
    shippingFeeAed: 20,
    sampleAddress: 'Alserkal Avenue, Al Quoz 1, Dubai, UAE',
  ),
  CountryRegion(
    code: 'IN',
    flag: '🇮🇳',
    country: 'India',
    currency: 'INR',
    rateFromAed: 23.5,
    decimals: 0,
    freeShippingThresholdAed: 300,
    shippingFeeAed: 35,
    sampleAddress: 'Indiranagar 100 Feet Rd, Bengaluru, India',
  ),
  CountryRegion(
    code: 'SA',
    flag: '🇸🇦',
    country: 'Saudi Arabia',
    currency: 'SAR',
    rateFromAed: 1.02,
    decimals: 2,
    freeShippingThresholdAed: 280,
    shippingFeeAed: 25,
    sampleAddress: 'Olaya District, King Fahd Rd, Riyadh, KSA',
  ),
  CountryRegion(
    code: 'GB',
    flag: '🇬🇧',
    country: 'United Kingdom',
    currency: 'GBP',
    rateFromAed: 0.215,
    decimals: 2,
    freeShippingThresholdAed: 350,
    shippingFeeAed: 45,
    sampleAddress: 'Marylebone High St, London W1U, UK',
  ),
  CountryRegion(
    code: 'US',
    flag: '🇺🇸',
    country: 'United States',
    currency: 'USD',
    rateFromAed: 0.272,
    decimals: 2,
    freeShippingThresholdAed: 350,
    shippingFeeAed: 45,
    sampleAddress: 'Mercer St, SoHo, New York, NY 10013',
  ),
  CountryRegion(
    code: 'EU',
    flag: '🇪🇺',
    country: 'Europe',
    currency: 'EUR',
    rateFromAed: 0.25,
    decimals: 2,
    freeShippingThresholdAed: 350,
    shippingFeeAed: 40,
    sampleAddress: 'Via Solferino 18, 20121 Milano MI, Italy',
  ),
];

class PrintFinish {
  final String name;
  final Color primary;
  final Color shaded;
  final Color highlight;

  const PrintFinish({
    required this.name,
    required this.primary,
    required this.shaded,
    required this.highlight,
  });
}

const printFinishes = <PrintFinish>[
  PrintFinish(
    name: 'Warm Ivory',
    primary: Color(0xFFF5EFE6),
    shaded: Color(0xFFDED4C6),
    highlight: Color(0xFFFCF9F4),
  ),
  PrintFinish(
    name: 'Sand',
    primary: Color(0xFFD8C7B2),
    shaded: Color(0xFFBCA890),
    highlight: Color(0xFFE6D8C6),
  ),
  PrintFinish(
    name: 'Stone',
    primary: Color(0xFF9A958E),
    shaded: Color(0xFF7E7972),
    highlight: Color(0xFFB0ABA4),
  ),
  PrintFinish(
    name: 'Matte Black',
    primary: Color(0xFF2A2826),
    shaded: Color(0xFF191817),
    highlight: Color(0xFF3E3B38),
  ),
  PrintFinish(
    name: 'Terracotta',
    primary: Color(0xFFB86B4B),
    shaded: Color(0xFF965135),
    highlight: Color(0xFFCC7F5F),
  ),
  PrintFinish(
    name: 'Sage',
    primary: Color(0xFF8A9A86),
    shaded: Color(0xFF6F7F6B),
    highlight: Color(0xFF9EAD9A),
  ),
];

class Product {
  final String id;
  final String name;
  final String category;
  final String description;
  final int baseWidthMm;
  final int baseDepthMm;
  final int baseHeightMm;
  final String material;
  final String defaultFinish;
  final double priceAed;
  final String shapeArchetype;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.baseWidthMm,
    required this.baseDepthMm,
    required this.baseHeightMm,
    required this.material,
    required this.defaultFinish,
    required this.priceAed,
    required this.shapeArchetype,
  });

  String get standardDimensions =>
      '$baseWidthMm × $baseDepthMm × $baseHeightMm mm';

  double calculatePriceAed({
    required bool isCustom,
    required int widthMm,
    required int depthMm,
  }) {
    if (!isCustom) return priceAed;
    final ratio = (widthMm * depthMm) / (baseWidthMm * baseDepthMm);
    final scaled = priceAed * (0.65 + 0.35 * ratio) + 15.0;
    return (scaled / 5).round() * 5.0;
  }
}

const demoProducts = <Product>[
  Product(
    id: 'KIT-001',
    name: 'Modular Spice Rack',
    category: 'Kitchen',
    description:
        'A refined 3-tier stepped modular system that keeps everyday spices neatly arranged.',
    baseWidthMm: 300,
    baseDepthMm: 120,
    baseHeightMm: 100,
    material: 'PETG',
    defaultFinish: 'Warm Ivory',
    priceAed: 160,
    shapeArchetype: 'stepped',
  ),
  Product(
    id: 'BTH-001',
    name: 'Toothbrush Holder',
    category: 'Bathroom',
    description:
        'A clean holder with internal drainage channels for daily bathroom order.',
    baseWidthMm: 120,
    baseDepthMm: 90,
    baseHeightMm: 110,
    material: 'PETG',
    defaultFinish: 'Warm Ivory',
    priceAed: 85,
    shapeArchetype: 'vessel',
  ),
  Product(
    id: 'DSK-001',
    name: 'Modular Desk Organizer',
    category: 'Desk',
    description:
        'A multi-compartment home for pens, tools, and workspace essentials.',
    baseWidthMm: 240,
    baseDepthMm: 160,
    baseHeightMm: 85,
    material: 'PLA+',
    defaultFinish: 'Sand',
    priceAed: 145,
    shapeArchetype: 'desk',
  ),
  Product(
    id: 'BDR-001',
    name: 'Jewellery Organizer',
    category: 'Bedroom',
    description: 'A simple display and storage piece for jewellery.',
    baseWidthMm: 220,
    baseDepthMm: 160,
    baseHeightMm: 55,
    material: 'PLA+',
    defaultFinish: 'Warm Ivory',
    priceAed: 165,
    shapeArchetype: 'tray',
  ),
  Product(
    id: 'BDR-002',
    name: 'Perfume Display Stand',
    category: 'Bedroom',
    description: 'A sculptural stepped display for fragrances.',
    baseWidthMm: 260,
    baseDepthMm: 140,
    baseHeightMm: 120,
    material: 'PETG',
    defaultFinish: 'Stone',
    priceAed: 180,
    shapeArchetype: 'plinth',
  ),
  Product(
    id: 'DIN-001',
    name: 'Dining Table Organizer',
    category: 'Dining',
    description: 'A versatile organizer for dining and tabletop essentials.',
    baseWidthMm: 250,
    baseDepthMm: 150,
    baseHeightMm: 80,
    material: 'PLA+',
    defaultFinish: 'Terracotta',
    priceAed: 125,
    shapeArchetype: 'desk',
  ),
  Product(
    id: 'LIV-001',
    name: 'Living Room Tray',
    category: 'Living',
    description: 'A minimal catch-all tray for remotes, keys, and objects.',
    baseWidthMm: 280,
    baseDepthMm: 180,
    baseHeightMm: 35,
    material: 'PLA+',
    defaultFinish: 'Sage',
    priceAed: 110,
    shapeArchetype: 'tray',
  ),
  Product(
    id: 'STO-001',
    name: 'Stackable Storage Box',
    category: 'Storage',
    description: 'A stackable storage box for household items.',
    baseWidthMm: 200,
    baseDepthMm: 150,
    baseHeightMm: 90,
    material: 'PETG',
    defaultFinish: 'Matte Black',
    priceAed: 95,
    shapeArchetype: 'stack',
  ),
];

class CartItem {
  final String key;
  final Product product;
  final String finishName;
  final bool isCustomSize;
  final int widthMm;
  final int depthMm;
  final double unitPriceAed;
  int quantity;

  CartItem({
    required this.key,
    required this.product,
    required this.finishName,
    required this.isCustomSize,
    required this.widthMm,
    required this.depthMm,
    required this.unitPriceAed,
    this.quantity = 1,
  });

  String get dimensionLabel =>
      isCustomSize ? 'Custom $widthMm×$depthMm mm' : 'Standard';
}

class ElettiApp extends StatelessWidget {
  const ElettiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ELETTI 3D',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: ElettiColors.ivory,
        colorScheme: ColorScheme.fromSeed(
          seedColor: ElettiColors.gold,
          brightness: Brightness.light,
          surface: ElettiColors.card,
        ),
        fontFamily: 'Georgia',
        appBarTheme: const AppBarTheme(
          backgroundColor: ElettiColors.ivory,
          foregroundColor: ElettiColors.ink,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
      ),
      home: const ElettiShell(),
    );
  }
}

class ElettiShell extends StatefulWidget {
  const ElettiShell({super.key});

  @override
  State<ElettiShell> createState() => _ElettiShellState();
}

class _ElettiShellState extends State<ElettiShell> {
  int _tab = 0;
  CountryRegion _region = supportedRegions.first;
  String _category = 'All';
  String _materialFilter = 'All Materials';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _wishlist = {'KIT-001', 'DSK-001'};
  final List<CartItem> _cart = [];

  static const categories = [
    'All',
    'Kitchen',
    'Bedroom',
    'Bathroom',
    'Dining',
    'Living',
    'Desk',
    'Storage',
  ];

  static const materials = ['All Materials', 'PETG', 'PLA+'];

  @override
  void initState() {
    super.initState();
    final defaultItem = demoProducts[2];
    _cart.add(
      CartItem(
        key: '${defaultItem.id}|Sand|Standard',
        product: defaultItem,
        finishName: 'Sand',
        isCustomSize: false,
        widthMm: defaultItem.baseWidthMm,
        depthMm: defaultItem.baseDepthMm,
        unitPriceAed: defaultItem.priceAed,
        quantity: 1,
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Product> get _visibleProducts {
    final q = _searchQuery.trim().toLowerCase();
    return demoProducts.where((p) {
      final matchesCat = _category == 'All' || p.category == _category;
      final matchesMat =
          _materialFilter == 'All Materials' || p.material == _materialFilter;
      final matchesQuery =
          q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q) ||
          p.material.toLowerCase().contains(q) ||
          p.description.toLowerCase().contains(q) ||
          p.id.toLowerCase().contains(q);
      return matchesCat && matchesMat && matchesQuery;
    }).toList();
  }

  int get _cartCount => _cart.fold(0, (sum, item) => sum + item.quantity);

  double get _cartSubtotalAed =>
      _cart.fold(0.0, (sum, item) => sum + item.unitPriceAed * item.quantity);

  void _toggleWishlist(Product product) {
    setState(() {
      if (!_wishlist.add(product.id)) _wishlist.remove(product.id);
    });
  }

  void _addConfiguredToCart({
    required Product product,
    required String finishName,
    required bool isCustomSize,
    required int widthMm,
    required int depthMm,
  }) {
    final priceAed = product.calculatePriceAed(
      isCustom: isCustomSize,
      widthMm: widthMm,
      depthMm: depthMm,
    );
    final key =
        '${product.id}|$finishName|${isCustomSize ? '${widthMm}x$depthMm' : 'Standard'}';

    setState(() {
      final existingIndex = _cart.indexWhere((item) => item.key == key);
      if (existingIndex >= 0) {
        _cart[existingIndex].quantity += 1;
      } else {
        _cart.add(
          CartItem(
            key: key,
            product: product,
            finishName: finishName,
            isCustomSize: isCustomSize,
            widthMm: widthMm,
            depthMm: depthMm,
            unitPriceAed: priceAed,
            quantity: 1,
          ),
        );
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} ($finishName) added to your bag'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: ElettiColors.darkButton,
      ),
    );
  }

  void _changeQuantity(int index, int delta) {
    setState(() {
      final next = _cart[index].quantity + delta;
      if (next <= 0) {
        _cart.removeAt(index);
      } else {
        _cart[index].quantity = next;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 840;
        final gridColumns = constraints.maxWidth >= 1100
            ? 4
            : (isDesktop ? 3 : 2);

        final pages = [
          _homePage(gridColumns),
          _explorePage(gridColumns),
          _wishlistPage(gridColumns),
          _bagPage(),
        ];

        final bodyContent = Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isDesktop ? 1200 : double.infinity,
            ),
            child: IndexedStack(index: _tab, children: pages),
          ),
        );

        return Scaffold(
          body: SafeArea(
            child: isDesktop
                ? Row(
                    children: [
                      NavigationRail(
                        backgroundColor: ElettiColors.card,
                        indicatorColor: ElettiColors.paper,
                        selectedIndex: _tab,
                        labelType: NavigationRailLabelType.all,
                        leading: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Text(
                            'ELETTI',
                            style: TextStyle(
                              color: ElettiColors.ink,
                              fontSize: 13,
                              letterSpacing: 2.2,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        onDestinationSelected: (value) =>
                            setState(() => _tab = value),
                        destinations: [
                          const NavigationRailDestination(
                            icon: Icon(Icons.home_outlined),
                            selectedIcon: Icon(Icons.home_rounded),
                            label: Text('Home'),
                          ),
                          const NavigationRailDestination(
                            icon: Icon(Icons.search_rounded),
                            selectedIcon: Icon(Icons.search),
                            label: Text('Explore'),
                          ),
                          const NavigationRailDestination(
                            icon: Icon(Icons.favorite_border),
                            selectedIcon: Icon(Icons.favorite),
                            label: Text('Wishlist'),
                          ),
                          NavigationRailDestination(
                            icon: Badge(
                              isLabelVisible: _cartCount > 0,
                              label: Text('$_cartCount'),
                              child: const Icon(Icons.shopping_bag_outlined),
                            ),
                            selectedIcon: const Icon(Icons.shopping_bag),
                            label: Text('Bag'),
                          ),
                        ],
                      ),
                      const VerticalDivider(width: 1, color: ElettiColors.line),
                      Expanded(child: bodyContent),
                    ],
                  )
                : bodyContent,
          ),
          bottomNavigationBar: isDesktop
              ? null
              : NavigationBar(
                  height: 68,
                  backgroundColor: ElettiColors.card,
                  indicatorColor: ElettiColors.paper,
                  selectedIndex: _tab,
                  onDestinationSelected: (value) => setState(() => _tab = value),
                  destinations: [
                    const NavigationDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home_rounded),
                      label: 'Home',
                    ),
                    const NavigationDestination(
                      icon: Icon(Icons.search_rounded),
                      selectedIcon: Icon(Icons.search),
                      label: 'Explore',
                    ),
                    const NavigationDestination(
                      icon: Icon(Icons.favorite_border),
                      selectedIcon: Icon(Icons.favorite),
                      label: 'Wishlist',
                    ),
                    NavigationDestination(
                      icon: Badge(
                        isLabelVisible: _cartCount > 0,
                        label: Text('$_cartCount'),
                        child: const Icon(Icons.shopping_bag_outlined),
                      ),
                      selectedIcon: const Icon(Icons.shopping_bag),
                      label: 'Bag',
                    ),
                  ],
                ),
        );
      },
    );
  }

  Widget _header({bool showBag = true}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 16, 12),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'BRAND NEW',
                  style: TextStyle(
                    color: ElettiColors.ink,
                    fontSize: 20,
                    letterSpacing: 2.6,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'DESIGNED TO ORGANIZE',
                  style: TextStyle(
                    color: ElettiColors.muted,
                    fontFamily: 'Arial',
                    fontSize: 8,
                    letterSpacing: 2.0,
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: _showRegionPicker,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: ElettiColors.paper,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: ElettiColors.line),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(_region.flag, style: const TextStyle(fontSize: 12)),
                  const SizedBox(width: 4),
                  Text(
                    _region.currency,
                    style: const TextStyle(
                      color: ElettiColors.ink,
                      fontFamily: 'Arial',
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 2),
                  const Icon(
                    Icons.keyboard_arrow_down,
                    size: 14,
                    color: ElettiColors.ink,
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            tooltip: 'Search products',
            onPressed: () => setState(() => _tab = 1),
            icon: const Icon(Icons.search, color: ElettiColors.ink),
          ),
          if (showBag)
            IconButton(
              tooltip: 'Shopping bag',
              onPressed: () => setState(() => _tab = 3),
              icon: Badge(
                isLabelVisible: _cartCount > 0,
                label: Text('$_cartCount'),
                child: const Icon(
                  Icons.shopping_bag_outlined,
                  color: ElettiColors.ink,
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _showRegionPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: ElettiColors.ivory,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
      ),
      builder: (sheetCtx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: ElettiColors.line,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'GLOBAL DELIVERY & CURRENCY',
              style: TextStyle(
                color: ElettiColors.gold,
                fontFamily: 'Arial',
                fontSize: 9,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Select Country & Currency',
              style: TextStyle(color: ElettiColors.ink, fontSize: 22),
            ),
            const SizedBox(height: 14),
            ...supportedRegions.map((region) {
              final selected = region.code == _region.code;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: InkWell(
                  onTap: () {
                    setState(() => _region = region);
                    Navigator.pop(sheetCtx);
                  },
                  borderRadius: BorderRadius.circular(5),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: selected ? ElettiColors.paper : ElettiColors.card,
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(
                        color: selected ? ElettiColors.gold : ElettiColors.line,
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(region.flag, style: const TextStyle(fontSize: 20)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                region.country,
                                style: const TextStyle(
                                  color: ElettiColors.ink,
                                  fontFamily: 'Arial',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                'Free shipping over ${region.format(region.freeShippingThresholdAed)}',
                                style: const TextStyle(
                                  color: ElettiColors.muted,
                                  fontFamily: 'Arial',
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          region.currency,
                          style: TextStyle(
                            color: selected
                                ? ElettiColors.gold
                                : ElettiColors.ink,
                            fontFamily: 'Arial',
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _homePage(int gridColumns) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _header()),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 4, 18, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _hero(),
                const SizedBox(height: 26),
                _sectionHeading('Shop by collection', 'View all', () {
                  setState(() {
                    _tab = 1;
                    _category = 'All';
                  });
                }),
                const SizedBox(height: 12),
                SizedBox(
                  height: 100,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: categories.skip(1).map(_collectionTile).toList(),
                  ),
                ),
                const SizedBox(height: 26),
                _sectionHeading('Selected for you', 'Explore', () {
                  setState(() => _tab = 1);
                }),
                const SizedBox(height: 13),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          sliver: _productGrid(demoProducts.take(4).toList(), gridColumns),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }

  Widget _hero() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(5),
      child: ColoredBox(
        color: const Color(0xFFE9DED0),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 24, 22, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'ITALIAN DESIGN · EVERYDAY ORDER',
                style: TextStyle(
                  color: Color(0xFF8C693F),
                  fontFamily: 'Arial',
                  fontSize: 9,
                  letterSpacing: 1.8,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'A beautiful space,\nstarts with order.',
                style: TextStyle(
                  color: ElettiColors.ink,
                  fontSize: 28,
                  height: 1.15,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Made-to-order 3D printed organizers tailored to your exact space.',
                style: TextStyle(
                  color: Color(0xFF514A42),
                  fontFamily: 'Arial',
                  fontSize: 11,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 18),
              ElevatedButton(
                onPressed: () => setState(() => _tab = 1),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ElettiColors.darkButton,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 13,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                child: const Text(
                  'EXPLORE COLLECTION  →',
                  style: TextStyle(
                    fontFamily: 'Arial',
                    fontSize: 9,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _collectionTile(String category) {
    return GestureDetector(
      onTap: () => setState(() {
        _category = category;
        _tab = 1;
      }),
      child: Container(
        width: 92,
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: ElettiColors.paper,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: ElettiColors.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(_categoryIcon(category), color: ElettiColors.gold, size: 24),
            Text(
              category.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: ElettiColors.ink,
                fontFamily: 'Arial',
                fontSize: 9,
                letterSpacing: .7,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _explorePage(int gridColumns) {
    final visible = _visibleProducts;
    return Column(
      children: [
        _header(),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 6, 18, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Explore',
                style: TextStyle(fontSize: 30, color: ElettiColors.ink),
              ),
              const SizedBox(height: 3),
              const Text(
                'Find the right piece for every space.',
                style: TextStyle(
                  color: ElettiColors.muted,
                  fontFamily: 'Arial',
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 14),
              Container(
                height: 45,
                decoration: BoxDecoration(
                  color: ElettiColors.paper,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (val) => setState(() => _searchQuery = val),
                  style: const TextStyle(
                    color: ElettiColors.ink,
                    fontFamily: 'Arial',
                    fontSize: 12,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Search name, room, or material (PETG, PLA+)...',
                    hintStyle: const TextStyle(
                      color: ElettiColors.muted,
                      fontFamily: 'Arial',
                      fontSize: 12,
                    ),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: ElettiColors.muted,
                      size: 19,
                    ),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(
                              Icons.close,
                              size: 16,
                              color: ElettiColors.ink,
                            ),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 34,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: categories.map((category) {
                    final selected = category == _category;
                    return GestureDetector(
                      onTap: () => setState(() => _category = category),
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: selected
                              ? ElettiColors.gold
                              : ElettiColors.paper,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          category,
                          style: TextStyle(
                            color: selected ? Colors.white : ElettiColors.ink,
                            fontFamily: 'Arial',
                            fontSize: 10,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Text(
                    'MATERIAL: ',
                    style: TextStyle(
                      color: ElettiColors.muted,
                      fontFamily: 'Arial',
                      fontSize: 9,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(width: 4),
                  ...materials.map((mat) {
                    final selected = mat == _materialFilter;
                    return Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: GestureDetector(
                        onTap: () => setState(() => _materialFilter = mat),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: selected
                                ? ElettiColors.darkButton
                                : ElettiColors.card,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                              color: selected
                                  ? ElettiColors.darkButton
                                  : ElettiColors.line,
                            ),
                          ),
                          child: Text(
                            mat,
                            style: TextStyle(
                              color: selected ? Colors.white : ElettiColors.ink,
                              fontFamily: 'Arial',
                              fontSize: 9,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: visible.isEmpty
              ? _emptyState(
                  Icons.search_off_rounded,
                  'No matching pieces',
                  'Try resetting your search or material filter.',
                )
              : GridView.builder(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
                  itemCount: visible.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: gridColumns,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 16,
                    childAspectRatio: .66,
                  ),
                  itemBuilder: (_, i) => _productCard(visible[i]),
                ),
        ),
      ],
    );
  }

  Widget _wishlistPage(int gridColumns) {
    final items = demoProducts.where((p) => _wishlist.contains(p.id)).toList();
    return Column(
      children: [
        _header(),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 6, 18, 16),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'My Wishlist',
                  style: TextStyle(fontSize: 30, color: ElettiColors.ink),
                ),
              ),
              Text(
                '${items.length} ITEMS',
                style: const TextStyle(
                  color: ElettiColors.muted,
                  fontFamily: 'Arial',
                  fontSize: 9,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: items.isEmpty
              ? _emptyState(
                  Icons.favorite_border,
                  'Your wishlist is waiting',
                  'Save the pieces you love.',
                )
              : GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  itemCount: items.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: gridColumns,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 16,
                    childAspectRatio: .66,
                  ),
                  itemBuilder: (_, i) => _productCard(items[i]),
                ),
        ),
      ],
    );
  }

  Widget _bagPage() {
    final subtotalAed = _cartSubtotalAed;
    final remainingAed = math.max(
      0.0,
      _region.freeShippingThresholdAed - subtotalAed,
    );
    final progress = (subtotalAed / _region.freeShippingThresholdAed).clamp(
      0.0,
      1.0,
    );
    final shippingAed = subtotalAed >= _region.freeShippingThresholdAed
        ? 0.0
        : _region.shippingFeeAed;

    return Column(
      children: [
        _header(showBag: false),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 6, 18, 12),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'Shopping Bag',
                  style: TextStyle(fontSize: 30, color: ElettiColors.ink),
                ),
              ),
              Text(
                '$_cartCount ITEMS',
                style: const TextStyle(
                  color: ElettiColors.muted,
                  fontFamily: 'Arial',
                  fontSize: 9,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
        if (_cart.isNotEmpty)
          Container(
            margin: const EdgeInsets.fromLTRB(18, 0, 18, 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: ElettiColors.paper,
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: ElettiColors.line),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        remainingAed == 0
                            ? 'Complimentary express delivery to ${_region.country} unlocked'
                            : 'Add ${_region.format(remainingAed)} more for free delivery',
                        style: const TextStyle(
                          color: ElettiColors.ink,
                          fontFamily: 'Arial',
                          fontSize: 10,
                        ),
                      ),
                    ),
                    Text(
                      '${(progress * 100).round()}%',
                      style: const TextStyle(
                        color: ElettiColors.gold,
                        fontFamily: 'Arial',
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 5,
                    backgroundColor: ElettiColors.line,
                    valueColor: const AlwaysStoppedAnimation(ElettiColors.gold),
                  ),
                ),
              ],
            ),
          ),
        Expanded(
          child: _cart.isEmpty
              ? _emptyState(
                  Icons.shopping_bag_outlined,
                  'Your bag is empty',
                  'Discover something beautiful for your home.',
                )
              : ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  itemCount: _cart.length,
                  separatorBuilder: (context, index) =>
                      const Divider(color: ElettiColors.line, height: 24),
                  itemBuilder: (_, i) {
                    final item = _cart[i];
                    return Row(
                      children: [
                        _isometricPreviewBox(
                          item.product,
                          finishName: item.finishName,
                          width: 88,
                          height: 88,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.product.name,
                                style: const TextStyle(
                                  color: ElettiColors.ink,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                '${item.finishName} · ${item.dimensionLabel}',
                                style: const TextStyle(
                                  color: ElettiColors.muted,
                                  fontFamily: 'Arial',
                                  fontSize: 10,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _region.format(item.unitPriceAed),
                                style: const TextStyle(
                                  color: ElettiColors.gold,
                                  fontFamily: 'Arial',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  _quantityButton(
                                    Icons.remove,
                                    () => _changeQuantity(i, -1),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    child: Text(
                                      '${item.quantity}',
                                      style: const TextStyle(
                                        color: ElettiColors.ink,
                                        fontFamily: 'Arial',
                                      ),
                                    ),
                                  ),
                                  _quantityButton(
                                    Icons.add,
                                    () => _changeQuantity(i, 1),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => setState(() => _cart.removeAt(i)),
                          icon: const Icon(
                            Icons.delete_outline,
                            color: ElettiColors.muted,
                          ),
                        ),
                      ],
                    );
                  },
                ),
        ),
        if (_cart.isNotEmpty) _checkoutPanel(subtotalAed, shippingAed),
      ],
    );
  }

  Widget _checkoutPanel(double subtotalAed, double shippingAed) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
      decoration: const BoxDecoration(
        color: ElettiColors.card,
        border: Border(top: BorderSide(color: ElettiColors.line)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Delivery (${_region.flag} ${_region.country})',
                style: const TextStyle(
                  color: ElettiColors.muted,
                  fontFamily: 'Arial',
                  fontSize: 12,
                ),
              ),
              Text(
                shippingAed == 0 ? 'FREE' : _region.format(shippingAed),
                style: const TextStyle(
                  color: ElettiColors.muted,
                  fontFamily: 'Arial',
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Estimated Total',
                style: TextStyle(
                  color: ElettiColors.ink,
                  fontFamily: 'Arial',
                  fontSize: 13,
                ),
              ),
              Text(
                _region.format(subtotalAed + shippingAed),
                style: const TextStyle(
                  color: ElettiColors.ink,
                  fontFamily: 'Arial',
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 49,
            child: ElevatedButton(
              onPressed: () => _showCheckoutSheet(subtotalAed + shippingAed),
              style: ElevatedButton.styleFrom(
                backgroundColor: ElettiColors.gold,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              child: const Text(
                'PROCEED TO CHECKOUT',
                style: TextStyle(
                  fontFamily: 'Arial',
                  fontSize: 10,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showCheckoutSheet(double totalAed) {
    String selectedPayment = 'Apple Pay';
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: ElettiColors.ivory,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
      ),
      builder: (sheetCtx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 26),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: ElettiColors.line,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'EXPRESS CHECKOUT',
                style: TextStyle(
                  color: ElettiColors.gold,
                  fontFamily: 'Arial',
                  fontSize: 9,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Order Summary',
                style: TextStyle(color: ElettiColors.ink, fontSize: 25),
              ),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: ElettiColors.card,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: ElettiColors.line),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'DELIVERY DESTINATION',
                      style: TextStyle(
                        color: ElettiColors.muted,
                        fontFamily: 'Arial',
                        fontSize: 9,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_region.flag} ${_region.country}',
                      style: const TextStyle(
                        color: ElettiColors.ink,
                        fontFamily: 'Arial',
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      _region.sampleAddress,
                      style: const TextStyle(
                        color: ElettiColors.muted,
                        fontFamily: 'Arial',
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'PAYMENT METHOD',
                style: TextStyle(
                  color: ElettiColors.muted,
                  fontFamily: 'Arial',
                  fontSize: 9,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 8),
              ...['Apple Pay', 'Credit / Debit Card', 'Tamara Split in 4'].map((
                method,
              ) {
                final active = selectedPayment == method;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: InkWell(
                    onTap: () => setModalState(() => selectedPayment = method),
                    borderRadius: BorderRadius.circular(5),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: active ? ElettiColors.paper : ElettiColors.card,
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(
                          color: active ? ElettiColors.gold : ElettiColors.line,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              method,
                              style: const TextStyle(
                                color: ElettiColors.ink,
                                fontFamily: 'Arial',
                                fontSize: 12,
                              ),
                            ),
                          ),
                          Icon(
                            active
                                ? Icons.radio_button_checked
                                : Icons.radio_button_off,
                            size: 18,
                            color: active
                                ? ElettiColors.gold
                                : ElettiColors.muted,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(sheetCtx);
                    setState(() {
                      _cart.clear();
                      _tab = 0;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Order confirmed via $selectedPayment (${_region.format(totalAed)})',
                        ),
                        backgroundColor: ElettiColors.darkButton,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ElettiColors.darkButton,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  child: Text(
                    'PAY ${_region.format(totalAed)}',
                    style: const TextStyle(
                      fontFamily: 'Arial',
                      fontSize: 10,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _productGrid(List<Product> products, int crossAxisCount) {
    return SliverGrid(
      delegate: SliverChildBuilderDelegate(
        (_, i) => _productCard(products[i]),
        childCount: products.length,
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 12,
        mainAxisSpacing: 16,
        childAspectRatio: .66,
      ),
    );
  }

  Widget _productCard(Product product) {
    final saved = _wishlist.contains(product.id);
    return GestureDetector(
      onTap: () => _showProductDetails(product),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(child: _isometricPreviewBox(product)),
                Positioned(
                  bottom: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: ElettiColors.card.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(
                      product.material,
                      style: const TextStyle(
                        color: ElettiColors.muted,
                        fontFamily: 'Arial',
                        fontSize: 8,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Material(
                    color: ElettiColors.card.withValues(alpha: 0.92),
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => _toggleWishlist(product),
                      child: Padding(
                        padding: const EdgeInsets.all(7),
                        child: Icon(
                          saved ? Icons.favorite : Icons.favorite_border,
                          color: saved ? ElettiColors.gold : ElettiColors.ink,
                          size: 17,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  product.category.toUpperCase(),
                  style: const TextStyle(
                    color: ElettiColors.gold,
                    fontFamily: 'Arial',
                    fontSize: 8,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              ...printFinishes
                  .take(4)
                  .map(
                    (f) => Container(
                      width: 7,
                      height: 7,
                      margin: const EdgeInsets.only(left: 3),
                      decoration: BoxDecoration(
                        color: f.primary,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: ElettiColors.line,
                          width: 0.6,
                        ),
                      ),
                    ),
                  ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            product.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: ElettiColors.ink,
              fontSize: 13,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _region.format(product.priceAed),
            style: const TextStyle(
              color: ElettiColors.ink,
              fontFamily: 'Arial',
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _isometricPreviewBox(
    Product product, {
    String? finishName,
    double? width,
    double? height,
  }) {
    final finish = printFinishes.firstWhere(
      (f) => f.name == (finishName ?? product.defaultFinish),
      orElse: () => printFinishes.first,
    );
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: ElettiColors.paper,
        borderRadius: BorderRadius.circular(5),
      ),
      child: CustomPaint(
        painter: _IsometricOrganizerPainter(
          archetype: product.shapeArchetype,
          finish: finish,
        ),
      ),
    );
  }

  void _showProductDetails(Product product) {
    String selectedFinish = product.defaultFinish;
    bool isCustomSize = false;
    int customW = product.baseWidthMm;
    int customD = product.baseDepthMm;
    double orbitYaw = 0.65;
    bool wireframe = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: ElettiColors.ivory,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
      ),
      builder: (sheetContext) => StatefulBuilder(
        builder: (ctx, setModalState) {
          final currentPriceAed = product.calculatePriceAed(
            isCustom: isCustomSize,
            widthMm: customW,
            depthMm: customD,
          );
          final finishObj = printFinishes.firstWhere(
            (f) => f.name == selectedFinish,
            orElse: () => printFinishes.first,
          );

          return DraggableScrollableSheet(
            expand: false,
            initialChildSize: .88,
            maxChildSize: .96,
            builder: (_, controller) => ListView(
              controller: controller,
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 26),
              children: [
                Center(
                  child: Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: ElettiColors.line,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                GestureDetector(
                  onHorizontalDragUpdate: (details) {
                    setModalState(() => orbitYaw += details.delta.dx * 0.02);
                  },
                  child: Container(
                    height: 240,
                    decoration: BoxDecoration(
                      color: ElettiColors.paper,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: ElettiColors.line),
                    ),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: CustomPaint(
                            painter: _IsometricOrganizerPainter(
                              archetype: product.shapeArchetype,
                              finish: finishObj,
                              yaw: orbitYaw,
                              wireframe: wireframe,
                              scaleW: customW / product.baseWidthMm,
                              scaleD: customD / product.baseDepthMm,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 10,
                          left: 10,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: ElettiColors.card.withValues(alpha: 0.92),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              '3D CAD · DRAG TO ROTATE 360°',
                              style: TextStyle(
                                color: ElettiColors.ink,
                                fontFamily: 'Arial',
                                fontSize: 8,
                                letterSpacing: 0.9,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 10,
                          right: 10,
                          child: InkWell(
                            onTap: () =>
                                setModalState(() => wireframe = !wireframe),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: wireframe
                                    ? ElettiColors.gold
                                    : ElettiColors.card,
                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(color: ElettiColors.line),
                              ),
                              child: Text(
                                wireframe ? 'CAD MESH' : 'SOLID',
                                style: TextStyle(
                                  color: wireframe
                                      ? Colors.white
                                      : ElettiColors.ink,
                                  fontFamily: 'Arial',
                                  fontSize: 9,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.category.toUpperCase(),
                            style: const TextStyle(
                              color: ElettiColors.gold,
                              fontFamily: 'Arial',
                              fontSize: 9,
                              letterSpacing: 1.5,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            product.name,
                            style: const TextStyle(
                              color: ElettiColors.ink,
                              fontSize: 25,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: Text(
                        _region.format(currentPriceAed),
                        style: const TextStyle(
                          color: ElettiColors.gold,
                          fontFamily: 'Arial',
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  product.description,
                  style: const TextStyle(
                    color: ElettiColors.muted,
                    fontFamily: 'Arial',
                    fontSize: 13,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'FINISH',
                      style: TextStyle(
                        color: ElettiColors.ink,
                        fontFamily: 'Arial',
                        fontSize: 10,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      selectedFinish,
                      style: const TextStyle(
                        color: ElettiColors.muted,
                        fontFamily: 'Arial',
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: printFinishes.map((f) {
                    final selected = f.name == selectedFinish;
                    return GestureDetector(
                      onTap: () => setModalState(() => selectedFinish = f.name),
                      child: Container(
                        width: 32,
                        height: 32,
                        margin: const EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          color: f.primary,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: selected
                                ? ElettiColors.gold
                                : ElettiColors.line,
                            width: selected ? 2.5 : 1,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: ElettiColors.card,
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: ElettiColors.line),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'DIMENSIONS',
                                  style: TextStyle(
                                    color: ElettiColors.ink,
                                    fontFamily: 'Arial',
                                    fontSize: 10,
                                    letterSpacing: 1.1,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Tailor width & depth to your shelf or drawer',
                                  style: TextStyle(
                                    color: ElettiColors.muted,
                                    fontFamily: 'Arial',
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ChoiceChip(
                            label: const Text(
                              'Standard',
                              style: TextStyle(fontSize: 10),
                            ),
                            selected: !isCustomSize,
                            onSelected: (_) => setModalState(() {
                              isCustomSize = false;
                              customW = product.baseWidthMm;
                              customD = product.baseDepthMm;
                            }),
                          ),
                          const SizedBox(width: 6),
                          ChoiceChip(
                            label: const Text(
                              'Custom mm',
                              style: TextStyle(fontSize: 10),
                            ),
                            selected: isCustomSize,
                            onSelected: (_) =>
                                setModalState(() => isCustomSize = true),
                          ),
                        ],
                      ),
                      if (isCustomSize) ...[
                        const SizedBox(height: 12),
                        Text(
                          'Width: $customW mm',
                          style: const TextStyle(
                            fontFamily: 'Arial',
                            fontSize: 11,
                          ),
                        ),
                        Slider(
                          value: customW.toDouble(),
                          min: (product.baseWidthMm * 0.7).roundToDouble(),
                          max: (product.baseWidthMm * 1.45).roundToDouble(),
                          activeColor: ElettiColors.gold,
                          onChanged: (v) =>
                              setModalState(() => customW = v.round()),
                        ),
                        Text(
                          'Depth: $customD mm',
                          style: const TextStyle(
                            fontFamily: 'Arial',
                            fontSize: 11,
                          ),
                        ),
                        Slider(
                          value: customD.toDouble(),
                          min: (product.baseDepthMm * 0.7).roundToDouble(),
                          max: (product.baseDepthMm * 1.45).roundToDouble(),
                          activeColor: ElettiColors.gold,
                          onChanged: (v) =>
                              setModalState(() => customD = v.round()),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'PRODUCT DETAILS',
                  style: TextStyle(
                    color: ElettiColors.ink,
                    fontFamily: 'Arial',
                    fontSize: 10,
                    letterSpacing: 1.3,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                _detailRow('SKU', product.id),
                _detailRow(
                  'Dimensions',
                  isCustomSize
                      ? '$customW × $customD × ${product.baseHeightMm} mm (Custom)'
                      : product.standardDimensions,
                ),
                _detailRow('Material', product.material),
                _detailRow('Finish', selectedFinish),
                const SizedBox(height: 20),
                SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(sheetContext);
                      _addConfiguredToCart(
                        product: product,
                        finishName: selectedFinish,
                        isCustomSize: isCustomSize,
                        widthMm: customW,
                        depthMm: customD,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ElettiColors.darkButton,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    child: Text(
                      'ADD TO BAG  ·  ${_region.format(currentPriceAed)}',
                      style: const TextStyle(
                        fontFamily: 'Arial',
                        fontSize: 10,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: ElettiColors.muted,
                fontFamily: 'Arial',
                fontSize: 12,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: ElettiColors.ink,
              fontFamily: 'Arial',
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _quantityButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(3),
      child: Container(
        width: 27,
        height: 27,
        decoration: BoxDecoration(
          border: Border.all(color: ElettiColors.line),
          borderRadius: BorderRadius.circular(3),
        ),
        child: Icon(icon, size: 14, color: ElettiColors.ink),
      ),
    );
  }

  Widget _emptyState(IconData icon, String title, String subtitle) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(35),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: ElettiColors.gold, size: 42),
            const SizedBox(height: 15),
            Text(
              title,
              style: const TextStyle(color: ElettiColors.ink, fontSize: 20),
            ),
            const SizedBox(height: 7),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: ElettiColors.muted,
                fontFamily: 'Arial',
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeading(String title, String action, VoidCallback onTap) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(color: ElettiColors.ink, fontSize: 19),
          ),
        ),
        TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            foregroundColor: ElettiColors.gold,
            padding: EdgeInsets.zero,
          ),
          child: Text(
            '$action  →',
            style: const TextStyle(fontFamily: 'Arial', fontSize: 10),
          ),
        ),
      ],
    );
  }

  IconData _categoryIcon(String category) {
    switch (category) {
      case 'Kitchen':
        return Icons.kitchen_outlined;
      case 'Bedroom':
        return Icons.bed_outlined;
      case 'Bathroom':
        return Icons.shower_outlined;
      case 'Dining':
        return Icons.restaurant_outlined;
      case 'Living':
        return Icons.chair_outlined;
      case 'Desk':
        return Icons.desk_outlined;
      case 'Storage':
        return Icons.inventory_2_outlined;
      default:
        return Icons.category_outlined;
    }
  }
}

class _IsometricOrganizerPainter extends CustomPainter {
  final String archetype;
  final PrintFinish finish;
  final double yaw;
  final bool wireframe;
  final double scaleW;
  final double scaleD;

  const _IsometricOrganizerPainter({
    required this.archetype,
    required this.finish,
    this.yaw = 0.65,
    this.wireframe = false,
    this.scaleW = 1.0,
    this.scaleD = 1.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height * 0.56;
    final unit = math.min(size.width, size.height) * 0.34;
    const pitch = 0.46;

    Offset project(double x, double y, double z) {
      final rx = x * math.cos(yaw) - z * math.sin(yaw);
      final rz = x * math.sin(yaw) + z * math.cos(yaw);
      final ry = y * math.cos(pitch) - rz * math.sin(pitch);
      return Offset(cx + rx * unit, cy - ry * unit);
    }

    void drawBox(
      double bx,
      double by,
      double bz,
      double w,
      double h,
      double d,
    ) {
      final hw = w / 2, hh = h / 2, hd = d / 2;
      final p000 = project(bx - hw, by - hh, bz - hd);
      final p100 = project(bx + hw, by - hh, bz - hd);
      final p110 = project(bx + hw, by + hh, bz - hd);
      final p010 = project(bx - hw, by + hh, bz - hd);
      final p001 = project(bx - hw, by - hh, bz + hd);
      final p101 = project(bx + hw, by - hh, bz + hd);
      final p111 = project(bx + hw, by + hh, bz + hd);
      final p011 = project(bx - hw, by + hh, bz + hd);

      final topPath = Path()..addPolygon([p010, p011, p111, p110], true);
      final leftPath = Path()..addPolygon([p000, p001, p011, p010], true);
      final rightPath = Path()..addPolygon([p001, p101, p111, p011], true);

      if (wireframe) {
        final wire = Paint()
          ..color = ElettiColors.gold
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2;
        canvas.drawPath(topPath, wire);
        canvas.drawPath(leftPath, wire);
        canvas.drawPath(rightPath, wire);
        canvas.drawLine(p100, p110, wire);
        canvas.drawLine(p100, p101, wire);
      } else {
        canvas.drawPath(topPath, Paint()..color = finish.highlight);
        canvas.drawPath(leftPath, Paint()..color = finish.primary);
        canvas.drawPath(rightPath, Paint()..color = finish.shaded);

        final edge = Paint()
          ..color = ElettiColors.ink.withValues(alpha: 0.14)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.8;
        canvas.drawPath(topPath, edge);
        canvas.drawPath(leftPath, edge);
        canvas.drawPath(rightPath, edge);
      }
    }

    final w = 1.25 * scaleW.clamp(0.75, 1.35);
    final d = 0.85 * scaleD.clamp(0.75, 1.35);

    switch (archetype) {
      case 'stepped':
        drawBox(0, -0.15, -d * 0.3, w, 0.75, d * 0.34);
        drawBox(0, -0.28, 0, w, 0.50, d * 0.34);
        drawBox(0, -0.40, d * 0.3, w, 0.26, d * 0.34);
        break;
      case 'desk':
        drawBox(-w * 0.2, -0.1, -d * 0.18, w * 0.48, 0.82, d * 0.48);
        drawBox(0, -0.36, d * 0.14, w, 0.32, d * 0.68);
        break;
      case 'plinth':
        drawBox(0, -0.38, 0, w, 0.26, d);
        drawBox(w * 0.12, -0.08, -d * 0.08, w * 0.54, 0.64, d * 0.64);
        break;
      case 'stack':
        drawBox(0, -0.32, 0, w * 0.85, 0.36, d * 0.85);
        drawBox(0, 0.06, 0, w * 0.85, 0.36, d * 0.85);
        break;
      case 'tray':
        drawBox(0, -0.42, 0, w * 1.05, 0.22, d);
        break;
      default:
        drawBox(0, -0.2, 0, w * 0.82, 0.68, d * 0.82);
    }
  }

  @override
  bool shouldRepaint(covariant _IsometricOrganizerPainter oldDelegate) {
    return oldDelegate.archetype != archetype ||
        oldDelegate.finish != finish ||
        oldDelegate.yaw != yaw ||
        oldDelegate.wireframe != wireframe ||
        oldDelegate.scaleW != scaleW ||
        oldDelegate.scaleD != scaleD;
  }
}
