import 'package:flutter/material.dart';

class Searchbarcontroll extends StatefulWidget {
  const Searchbarcontroll({super.key});

  @override
  State<Searchbarcontroll> createState() => _SearchbarcontrollState();
}

class _SearchbarcontrollState extends State<Searchbarcontroll> {
  final List<String> vegetables = [
    'Tomato',
    'Potato',
    'Cabbage',
    'Carrot',
    'Onion',
    'Garlic',
    'Cauliflower',
    'Broccoli',
    'Spinach',
    'Peas',
    'Chili',
    'Cucumber',
    'Pumpkin',
  ];
  late SearchController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = SearchController();
  }

  @override
  Widget build(BuildContext context) {
    
    return SearchAnchor.bar(
     
      viewElevation: 5,
      dividerColor: Colors.black,
      barShape: WidgetStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.black, width: 1),
        ),
      ),
      isFullScreen: false,
      viewBackgroundColor: Colors.white,
      viewLeading: Icon(Icons.search),
      barBackgroundColor: WidgetStateProperty.all(Colors.white),
      barHintText: "Search Vegetables ....",
      searchController: _searchController,
      suggestionsBuilder: (context, controller) {
        final query = controller.text.toLowerCase();
        final filtered = vegetables
            .where((v) => v.toLowerCase().contains(query))
            .toList();
        return filtered.map((veg) {
          return ListTile(
            title: Text(veg),
            onTap: () {
              controller.closeView(veg);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text("You selected :$veg")));
            },
          );
        });
      },
    );
  }
}