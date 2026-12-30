import 'package:material_ui/material_ui.dart';
import 'package:mobileapplicationapp/widgets/auth_widgets.dart';
import 'package:mobileapplicationapp/widgets/craft_card.dart';

// Dummy data for the static Explore design.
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

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(
            child: Column(
              children: [
                Padding(padding: EdgeInsets.all(20), child: _Header()),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: _SearchBox(),
                ),
                SizedBox(height: 18),
                _CategoryChips(),
                SizedBox(height: 20),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: _ResultsRow(),
                ),
                SizedBox(height: 16),
              ],
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            sliver: SliverGrid.builder(
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 240,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                mainAxisExtent: CraftCard.heightOf(context),
              ),
              itemCount: _crafts.length,
              itemBuilder: (_, index) => CraftCard(craft: _crafts[index]),
            ),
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

/// Looks like a search field but is display only.
class _SearchBox extends StatelessWidget {
  const _SearchBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E5E5)),
      ),
      child: const Row(
        children: [
          Icon(Icons.search, size: 20, color: Color(0xFF8A8A8A)),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              "Search crafts, artisans, or materials...",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 14, color: Color(0xFF9E9E9E)),
            ),
          ),
        ],
      ),
    );
  }
}

/// Display-only category chips, with "All" shown as selected.
class _CategoryChips extends StatelessWidget {
  const _CategoryChips();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        spacing: 8,
        children: [
          for (final category in _categories)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
              decoration: ShapeDecoration(
                color: category == "All"
                    ? const Color(0xFF737373)
                    : const Color(0xFFEFEEE9),
                shape: const StadiumBorder(),
              ),
              child: Text(
                category,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: category == "All"
                      ? Colors.white
                      : const Color(0xFF44443E),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ResultsRow extends StatelessWidget {
  const _ResultsRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            "${_crafts.length} crafts available",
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
    );
  }
}
