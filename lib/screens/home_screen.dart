import 'package:flutter/material.dart';
import '../models/property_model.dart';
import '../widgets/property_card.dart';
import 'property_details_screen.dart';
import 'add_property_screen.dart';
import '../data/app_data.dart';
import '../widgets/custom_drawer.dart';
import 'my_properties_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
   final TextEditingController searchController = TextEditingController();
 
  int selectedIndex = 0;
 
  String selectedCategory = "All";
 
  List<PropertyModel> get properties => AppData.properties;
 
  List<PropertyModel> get filteredProperties {
    final query = searchController.text.toLowerCase();
 
    return AppData.properties.where((p) {
      final matchSearch =
          p.title.toLowerCase().contains(query) ||
          p.address.toLowerCase().contains(query);
 
      final matchCategory = selectedCategory == "All"
          ? true
          : p.category == selectedCategory;
 
      return matchSearch && matchCategory;
    }).toList();
  }
 
  @override
  void initState() {
    super.initState();
 
    // Rebuild whenever the search text changes.
    searchController.addListener(() {
      setState(() {});
    });
 
    // Rebuild whenever AppData changes (add/edit/delete property)
    // from ANY screen, so this screen stays in sync.
    AppData.addListener(refresh);
  }
 
  void refresh() {
    setState(() {});
  }
 
  @override
  void dispose() {
    searchController.dispose();
    AppData.removeListener(refresh);
    super.dispose();
  }
 
  Future<void> openAddPropertyScreen() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddPropertyScreen()),
    );
 
    // No need to manually add the result here.
    // AddPropertyScreen already calls AppData.addProperty(),
    // which calls notify() and triggers refresh() via the listener.
  }
 
  void toggleFavorite(int index) {
    setState(() {
      final property = filteredProperties[index];
 
      property.isFavorite = !property.isFavorite;
 
      if (property.isFavorite) {
        if (!AppData.savedProperties.any((p) => p.id == property.id)) {
          AppData.savedProperties.add(property);
        }
      } else {
        AppData.savedProperties.removeWhere((p) => p.id == property.id);
      }
    });
  }
 
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
 
      appBar: AppBar(
        title: const Text("OpenRent"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
 
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("Location", style: TextStyle(color: Colors.grey)),
                      SizedBox(height: 4),
                      Text(
                        "Sylhet",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
 
                  IconButton(
                    icon: const Icon(Icons.notifications_none, size: 28),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("No new notifications")),
                      );
                    },
                  ),
                ],
              ),
 
              const SizedBox(height: 25),
 
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: searchController,
                      decoration: InputDecoration(
                        hintText: "Search address...",
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
 
                  const SizedBox(width: 10),
 
                  InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Filter feature coming soon"),
                        ),
                      );
                    },
                    child: Container(
                      width: 55,
                      height: 55,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.tune, color: Colors.white),
                    ),
                  ),
                ],
              ),
 
              const SizedBox(height: 20),
 
              // CATEGORY CHIPS
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ChoiceChip(
                      label: const Text("All"),
                      selected: selectedCategory == "All",
                      onSelected: (_) {
                        setState(() {
                          selectedCategory = "All";
                        });
                      },
                    ),
 
                    const SizedBox(width: 8),
 
                    ChoiceChip(
                      label: const Text("House"),
                      selected: selectedCategory == "House",
                      onSelected: (_) {
                        setState(() {
                          selectedCategory = "House";
                        });
                      },
                    ),
 
                    const SizedBox(width: 8),
 
                    ChoiceChip(
                      label: const Text("Apartment"),
                      selected: selectedCategory == "Apartment",
                      onSelected: (_) {
                        setState(() {
                          selectedCategory = "Apartment";
                        });
                      },
                    ),
 
                    const SizedBox(width: 8),
 
                    ChoiceChip(
                      label: const Text("Villa"),
                      selected: selectedCategory == "Villa",
                      onSelected: (_) {
                        setState(() {
                          selectedCategory = "Villa";
                        });
                      },
                    ),
 
                    const SizedBox(width: 8),
 
                    ChoiceChip(
                      label: const Text("Hotel"),
                      selected: selectedCategory == "Hotel",
                      onSelected: (_) {
                        setState(() {
                          selectedCategory = "Hotel";
                        });
                      },
                    ),
                  ],
                ),
              ),
 
              const SizedBox(height: 25),
 
              // NEAR FROM YOU
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Near From You",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/all-properties');
                    },
                    child: const Text(
                      "See More",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
 
              const SizedBox(height: 15),
 
              SizedBox(
                height: 260,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: filteredProperties.length,
                  itemBuilder: (context, index) {
                    final property = filteredProperties[index];
 
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                PropertyDetailsScreen(property: property),
                          ),
                        );
                      },
                      child: Container(
                        width: 220,
                        margin: const EdgeInsets.only(right: 15),
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),
 
                              child: property.images.isNotEmpty
                                  ? Image.memory(
                                      property.images[0],
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: double.infinity,
                                    )
                                  : Container(
                                      color: Colors.grey.shade300,
                                      child: const Center(
                                        child: Icon(Icons.home, size: 80),
                                      ),
                                    ),
                            ),
 
                            Positioned(
                              bottom: 15,
                              left: 15,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    property.title,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
 
                                  Text(
                                    property.address,
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
 
              const SizedBox(height: 25),
 
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Best For You",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/all-properties');
                    },
                    child: const Text(
                      "See More",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
 
              const SizedBox(height: 15),
 
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredProperties.length,
                itemBuilder: (context, index) {
                  final property = filteredProperties[index];
 
                  return PropertyCard(
                    property: property,
 
                    onFavoriteTap: () {
                      toggleFavorite(index);
                    },
 
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              PropertyDetailsScreen(property: property),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: openAddPropertyScreen,
        child: const Icon(Icons.add),
      ),
 
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
 
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
 
        backgroundColor: Colors.white,
 
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
 
          if (index == 1) {
            Navigator.pushNamed(context, '/saved-properties');
          }
 
          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const MyPropertiesScreen()),
            );
          }
 
          if (index == 3) {
            Navigator.pushNamed(context, '/profile');
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Saved"),
          BottomNavigationBarItem(
            icon: Icon(Icons.apartment),
            label: "My Properties",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
 
    );
  }
}
 