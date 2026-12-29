import 'package:material_ui/material_ui.dart';
import 'package:mobileapplicationapp/widgets/auth_widgets.dart';
import 'package:mobileapplicationapp/widgets/craft_card.dart';

const _crafts = [
  Craft(
    name: "Handmade woolen Shawl",
    category: "Pashmina",
    artisan: "Lalitpur Weavers",
    price: 6500,
    stock: 8,
    image: "assets/images/pashmina_shawl.png",
  ),
  Craft(
    name: "Hammered Brass Singing Bowl",
    category: "Singing Bowls",
    artisan: "Patan Metal Craft",
    price: 3200,
    stock: 5,
    image: "assets/images/singing_bowl.png",
  ),
  Craft(
    name: "Bhaktapur Black Clay Tea Set",
    category: "Pottery",
    artisan: "Pottery Square",
    price: 1850,
    stock: 2,
    image: "assets/images/clay_tea_set.png",
  ),
  Craft(
    name: "Carved Newari Peacock Window",
    category: "Woodcraft",
    artisan: "Bungamati Carvers",
    price: 4900,
    stock: 4,
    image: "assets/images/peacock_window.png",
  ),
];

const _categories = [
  "All",
  "Pashmina",
  "Singing Bowls",
  "Pottery",
  "Woodcraft",
];

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        bottom: false,
        child: IndexedStack(
          index: _tab,
          children: const [
            _ExploreTab(),
            Center(child: Text("Favourites")),
            Center(child: Text("Profile")),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        onTap: (index) => setState(() => _tab = index),
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.brand,
        unselectedItemColor: AppColors.muted,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.storefront_outlined),
            label: "Explore",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Favourites",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

class _ExploreTab extends StatefulWidget {
  const _ExploreTab();

  @override
  State<_ExploreTab> createState() => _ExploreTabState();
}

class _ExploreTabState extends State<_ExploreTab> {
  String _category = "All";
  String _query = "";

  List<Craft> get _visibleCrafts {
    final query = _query.trim().toLowerCase();
    return _crafts.where((craft) {
      final inCategory = _category == "All" || craft.category == _category;
      final searchable = "${craft.name} ${craft.artisan} ${craft.category}"
          .toLowerCase();
      return inCategory && searchable.contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final crafts = _visibleCrafts;

    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 20, 20, 20),
                child: _Header(),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: _searchField(),
              ),
              const SizedBox(height: 18),
              _categoryChips(),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        "${crafts.length} "
                        "${crafts.length == 1 ? 'craft' : 'crafts'} available",
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF4B4B45),
                        ),
                      ),
                    ),
                    const Text(
                      "Handcrafted in Nepal",
                      style: TextStyle(fontSize: 13, color: Color(0xFF9E9E9E)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
        if (crafts.isEmpty)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(40),
              child: Text(
                "No crafts found",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: AppColors.muted),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            sliver: SliverGrid.builder(
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 240,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                mainAxisExtent: CraftCard.heightOf(context),
              ),
              itemCount: crafts.length,
              itemBuilder: (_, index) => CraftCard(craft: crafts[index]),
            ),
          ),
      ],
    );
  }

  Widget _searchField() {
    OutlineInputBorder border(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: color),
    );

    return TextField(
      onChanged: (value) => setState(() => _query = value),
      textInputAction: TextInputAction.search,
      style: const TextStyle(fontSize: 14, color: AppColors.text),
      decoration: InputDecoration(
        hintText: "Search crafts, artisans, or materials...",
        hintStyle: const TextStyle(color: Color(0xFF9E9E9E)),
        prefixIcon: const Icon(
          Icons.search,
          size: 20,
          color: Color(0xFF8A8A8A),
        ),
        filled: true,
        fillColor: Colors.white,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
        enabledBorder: border(const Color(0xFFE5E5E5)),
        focusedBorder: border(AppColors.brand),
      ),
    );
  }

  Widget _categoryChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        spacing: 8,
        children: [
          for (final category in _categories)
            ChoiceChip(
              label: Text(category),
              selected: category == _category,
              onSelected: (_) => setState(() => _category = category),
              showCheckmark: false,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              labelStyle: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: category == _category
                    ? Colors.white
                    : const Color(0xFF44443E),
              ),
              backgroundColor: const Color(0xFFEFEEE9),
              selectedColor: const Color(0xFF737373),
              side: BorderSide.none,
              shape: const StadiumBorder(),
            ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Handmade Nepali Crafts",
                style: TextStyle(fontSize: 13, color: AppColors.muted),
              ),
              SizedBox(height: 4),
              Text(
                "Crafted Nepal",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.text,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color(0xFFFEF3C7),
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFFDE68A)),
          ),
          child: const Text(
            "RS",
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Color(0xFF78350F),
            ),
          ),
        ),
      ],
    );
  }
}
