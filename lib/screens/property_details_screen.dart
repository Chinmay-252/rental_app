import '../data/app_data.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../models/property_model.dart';
import '../widgets/custom_drawer.dart';
 
const _primaryColor = Color(0xFF2563EB);
 
/// Allows PageView / scrollables to be dragged with a mouse as well as
/// touch, which is required for swipe gestures to work on Flutter Web
/// and desktop (the default behavior only allows touch/stylus).
class _MouseDragScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.stylus,
        PointerDeviceKind.trackpad,
      };
}

class PropertyDetailsScreen extends StatefulWidget {
  final PropertyModel property;

  const PropertyDetailsScreen({super.key, required this.property});

  @override
  State<PropertyDetailsScreen> createState() => _PropertyDetailsScreenState();
}

class _PropertyDetailsScreenState extends State<PropertyDetailsScreen> {
 final PageController _imageController = PageController();
  int _currentImage = 0;
 
  // Always look up the latest version of this property from AppData,
  // by id, so edits made on MyPropertiesScreen are reflected here too.
  PropertyModel get property {
    return AppData.properties.firstWhere(
      (p) => p.id == widget.property.id,
      orElse: () => widget.property,
    );
  }
 
  bool get isSaved {
    return AppData.savedProperties.any((p) => p.id == widget.property.id);
  }
 
  /// Modern replacement for the old Card + ListTile info row.
  /// Renders as a compact tile with an icon badge, label and value.
  Widget infoTile(IconData icon, String title, String value) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: _primaryColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: _primaryColor, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade500,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
 
  /// Full-width tile used for longer values such as timestamps.
  Widget wideInfoTile(IconData icon, String title, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: _primaryColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: _primaryColor, size: 18),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade500,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
 
  @override
  void initState() {
    super.initState();
    AppData.addListener(refresh);
  }
 
  void refresh() {
    setState(() {});
  }
 
  @override
  void dispose() {
    AppData.removeListener(refresh);
    _imageController.dispose();
    super.dispose();
  }
 
  @override
  Widget build(BuildContext context) {
    final property = this.property;
 
    // If the property was deleted while this screen was open,
    // pop back automatically.
    if (!AppData.properties.any((p) => p.id == widget.property.id)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (Navigator.canPop(context)) {
          Navigator.pop(context);
        }
      });
    }
 
    return Scaffold(
      drawer: const CustomDrawer(),
      appBar: AppBar(
        title: const Text("Property Details"),
        centerTitle: true,
        backgroundColor: _primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isSaved ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
            ),
            onPressed: () {
              setState(() {
                if (isSaved) {
                  AppData.savedProperties.removeWhere(
                    (p) => p.id == property.id,
                  );
                  property.isFavorite = false;
                } else {
                  AppData.savedProperties.add(property);
                  property.isFavorite = true;
                }
              });
 
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isSaved ? "Property saved" : "Property removed",
                  ),
                ),
              );
            },
          ),
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          ),
        ],
      ),
 
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 280,
              width: double.infinity,
              child: property.images.isEmpty
                  ? Container(
                      color: Colors.grey.shade300,
                      child: const Center(child: Icon(Icons.home, size: 80)),
                    )
                  : Stack(
                      children: [
                        ScrollConfiguration(
                          behavior: _MouseDragScrollBehavior(),
                          child: PageView.builder(
                            controller: _imageController,
                            itemCount: property.images.length,
                            onPageChanged: (index) {
                              setState(() {
                                _currentImage = index;
                              });
                            },
                            itemBuilder: (context, index) {
                              return Image.memory(
                                property.images[index],
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: 280,
                              );
                            },
                          ),
                        ),
                        if (property.images.length > 1) ...[
                          Positioned(
                            top: 16,
                            right: 16,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.45),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                "${_currentImage + 1}/${property.images.length}",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          // Previous arrow
                          if (_currentImage > 0)
                            Positioned(
                              left: 8,
                              top: 0,
                              bottom: 0,
                              child: Center(
                                child: _NavArrow(
                                  icon: Icons.chevron_left,
                                  onTap: () {
                                    _imageController.previousPage(
                                      duration:
                                          const Duration(milliseconds: 250),
                                      curve: Curves.easeOut,
                                    );
                                  },
                                ),
                              ),
                            ),
                          // Next arrow
                          if (_currentImage < property.images.length - 1)
                            Positioned(
                              right: 8,
                              top: 0,
                              bottom: 0,
                              child: Center(
                                child: _NavArrow(
                                  icon: Icons.chevron_right,
                                  onTap: () {
                                    _imageController.nextPage(
                                      duration:
                                          const Duration(milliseconds: 250),
                                      curve: Curves.easeOut,
                                    );
                                  },
                                ),
                              ),
                            ),
                          Positioned(
                            bottom: 14,
                            left: 0,
                            right: 0,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                property.images.length,
                                (index) => AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 3),
                                  width: index == _currentImage ? 18 : 7,
                                  height: 7,
                                  decoration: BoxDecoration(
                                    color: index == _currentImage
                                        ? Colors.white
                                        : Colors.white.withOpacity(0.5),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    property.title,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
 
                  const SizedBox(height: 10),
 
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.red),
                      const SizedBox(width: 5),
                      Text(
                        property.address,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
 
                  const SizedBox(height: 20),
 
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            const Icon(Icons.bed),
                            const SizedBox(height: 5),
                            Text("${property.bedrooms}"),
                            const Text("Bedrooms"),
                          ],
                        ),
                        Column(
                          children: [
                            const Icon(Icons.bathtub),
                            const SizedBox(height: 5),
                            Text("${property.bathrooms}"),
                            const Text("Bathrooms"),
                          ],
                        ),
                      ],
                    ),
                  ),
 
                  const SizedBox(height: 20),
 
                  Text(
                    "৳ ${property.rentPrice.toStringAsFixed(0)} / Month",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
 
                  const SizedBox(height: 25),
 
                  const Text(
                    "Description",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
 
                  const SizedBox(height: 10),
 
                  Text(
                    property.description,
                    style: const TextStyle(fontSize: 16, height: 1.6),
                  ),
 
                  const SizedBox(height: 25),
 
                  // -------------------------------------------------
                  // Property Information — modern 2-column grid
                  // -------------------------------------------------
                  const Text(
                    "Property Information",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
 
                  const SizedBox(height: 16),
 
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 2.6,
                    children: [
                      infoTile(Icons.badge_outlined, "Owner Name", property.ownerName),
                      infoTile(Icons.phone_outlined, "Owner Phone", property.ownerPhone),
                      infoTile(Icons.group_outlined, "Property Type", property.propertyType),
                      infoTile(Icons.location_city_outlined, "City", property.city),
                      infoTile(Icons.holiday_village_outlined, "Area", property.area),
                      infoTile(Icons.square_foot_outlined, "House Size", property.houseSize),
                      infoTile(Icons.layers_outlined, "Floor Number", property.floorNumber),
                      infoTile(
                        Icons.local_parking_outlined,
                        "Parking",
                        property.parkingAvailable ? "Available" : "Not Available",
                      ),
                    ],
                  ),
 
                  const SizedBox(height: 12),
 
                  infoTile(Icons.flag_outlined, "Status", property.status),
 
                  const SizedBox(height: 16),
 
                  wideInfoTile(
                    Icons.calendar_today_outlined,
                    "Created",
                    property.createdTime.toString(),
                  ),
 
                  wideInfoTile(
                    Icons.update_outlined,
                    "Updated",
                    property.updatedTime.toString(),
                  ),
 
                  const SizedBox(height: 14),
 
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.call),
                          label: const Text("Call Owner"),
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 55),
                          ),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Owner contact feature coming soon",
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
 
                  const SizedBox(height: 15),
 
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.message),
                          label: const Text("Message Owner"),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 55),
                          ),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Chat feature coming soon"),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
 
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.home_work),
                      label: const Text(
                        "Rent Now",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 55),
                      ),
                      onPressed: property.isAvailable
                          ? () {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    title: const Text("Confirm Rent"),
                                    content: Text(
                                      "Do you want to rent ${property.title} for ৳${property.rentPrice.toStringAsFixed(0)} per month?",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        child: const Text("Cancel"),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          setState(() {
                                            property.isAvailable = false;
                                          });
 
                                          AppData.notify();
 
                                          Navigator.pop(context);
 
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                "${property.title} rented successfully!",
                                              ),
                                            ),
                                          );
                                        },
                                        child: const Text("Confirm"),
                                      ),
                                    ],
                                  );
                                },
                              );
                            }
                          : null,
                    ),
                  ),
 
                  const SizedBox(height: 20),
 
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: property.isAvailable
                          ? Colors.green.shade100
                          : Colors.red.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          property.isAvailable
                              ? Icons.check_circle
                              : Icons.cancel,
                          color: property.isAvailable
                              ? Colors.green
                              : Colors.red,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          property.isAvailable
                              ? "Available for Rent"
                              : "Already Rented",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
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
}
 
/// Small circular left/right arrow button overlaid on the image carousel,
/// used for navigating images with a mouse click (web/desktop).
class _NavArrow extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
 
  const _NavArrow({required this.icon, required this.onTap});
 
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withOpacity(0.35),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 36,
          height: 36,
          child: Icon(icon, color: Colors.white, size: 24),
        ),
      ),
    );
  }
}
 