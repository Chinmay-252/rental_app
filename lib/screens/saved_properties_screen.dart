import 'package:flutter/material.dart';
import '../models/property_model.dart';
import '../widgets/property_card.dart';
import '../widgets/custom_drawer.dart';
import 'property_details_screen.dart';
import '../data/app_data.dart';

class SavedPropertiesScreen extends StatefulWidget {
  const SavedPropertiesScreen({super.key});

  @override
  State<SavedPropertiesScreen> createState() => _SavedPropertiesScreenState();
}

class _SavedPropertiesScreenState extends State<SavedPropertiesScreen> {
   void removeFavorite(int index) {
    setState(() {
      AppData.savedProperties[index]
          .isFavorite = false;
 
      AppData.savedProperties
          .removeAt(index);
    });
 
    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content:
            Text("Removed from favorites"),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
     List<PropertyModel> savedProperties =
        AppData.savedProperties;
 
 
    return Scaffold(
      drawer: const CustomDrawer(),
 
      appBar: AppBar(
        title:
            const Text("Saved Properties"),
            centerTitle: true,
            backgroundColor: Colors.blue,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              Builder(
                builder: (context) => IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              ),
            ],
      ),
      body: savedProperties.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 80,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 15),
                  Text(
                    "No saved properties",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding:
                  const EdgeInsets.all(16),
              itemCount:
                  savedProperties.length,
              itemBuilder:
                  (context, index) {
                final property =
                    savedProperties[index];
 
                return Card(
                  margin:
                      const EdgeInsets.only(
                    bottom: 16,
                  ),
                  child: Column(
                    children: [
                      PropertyCard(
                        property: property,
                        onFavoriteTap: () {
                          removeFavorite(
                              index);
                        },
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  PropertyDetailsScreen(
                                property:
                                    property,
                              ),
                            ),
                          );
                        },
                      ),
 
                      Padding(
                        padding:
                            const EdgeInsets.all(
                                12),
                        child: SizedBox(
                          width:
                              double.infinity,
                          child:
                              ElevatedButton.icon(
                            icon: const Icon(
                              Icons
                                  .favorite_border,
                            ),
                            label: const Text(
                              "Unsave Property",
                            ),
                            style:
                                ElevatedButton
                                    .styleFrom(
                              backgroundColor:
                                  Colors.red,
                              foregroundColor:
                                  Colors.white,
                            ),
                            onPressed: () {
                              removeFavorite(
                                  index);
                            },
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
}
 
 