import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../models/property_model.dart';
import '../widgets/custom_drawer.dart';
import 'property_details_screen.dart';
import 'edit_property_screen.dart';
 
const _primaryColor = Color(0xFF2563EB);
const _bgColor = Color(0xFFF4F6FA);

class MyPropertiesScreen extends StatefulWidget {
  const MyPropertiesScreen({super.key});

  @override
  State<MyPropertiesScreen> createState() => _MyPropertiesScreenState();
}

class _MyPropertiesScreenState extends State<MyPropertiesScreen> {
 List<PropertyModel> get myProperties => AppData.properties;
 
  @override
  void initState() {
    super.initState();
    AppData.addListener(refresh);
  }
 
  void refresh() => setState(() {});
 
  @override
  void dispose() {
    AppData.removeListener(refresh);
    super.dispose();
  }
 
  void openDetails(PropertyModel property) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PropertyDetailsScreen(property: property),
      ),
    );
  }
 
  void editProperty(PropertyModel property) async {
    final updated = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditPropertyScreen(property: property),
      ),
    );
    if (updated != null && updated is PropertyModel) {
      AppData.updateProperty(updated);
    }
  }
 
  void confirmDelete(PropertyModel property) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          "Delete Property",
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        content: Text(
          "Are you sure you want to delete \"${property.title}\"? This action cannot be undone.",
          style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text("Cancel",
                style: TextStyle(color: Colors.grey.shade600)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              setState(() => AppData.deleteProperty(property.id));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade400,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }
 
  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return Colors.green;
      case 'rented':
        return Colors.orange;
      default:
        return Colors.blue;
    }
  }
 
  Color _statusBg(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return Colors.green.shade50;
      case 'rented':
        return Colors.orange.shade50;
      default:
        return Colors.blue.shade50;
    }
  }
 
  @override
  Widget build(BuildContext context) {
    final properties = AppData.properties;
 
    return Scaffold(
      drawer: const CustomDrawer(),
      backgroundColor: _bgColor,
      appBar: AppBar(
        title: const Text(
          "My Properties",
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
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
      body: properties.isEmpty
          ? _buildEmptyState()
          : Column(
              children: [
                // Summary bar
                Container(
                  color: _primaryColor,
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _statItem(
                          label: "Total",
                          value: "${properties.length}",
                          icon: Icons.home_outlined,
                        ),
                        _divider(),
                        _statItem(
                          label: "Approved",
                          value: "${properties.where((p) => p.status.toLowerCase() == 'approved').length}",
                          icon: Icons.check_circle_outline,
                        ),
                        _divider(),
                        _statItem(
                          label: "Rented",
                          value: "${properties.where((p) => p.status.toLowerCase() == 'rented').length}",
                          icon: Icons.key_outlined,
                        ),
                        _divider(),
                        _statItem(
                          label: "Pending",
                          value: "${properties.where((p) => p.status.toLowerCase() == 'pending').length}",
                          icon: Icons.hourglass_empty_outlined,
                        ),
                      ],
                    ),
                  ),
                ),
 
                // List
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: properties.length,
                    itemBuilder: (context, index) {
                      return _propertyCard(properties[index]);
                    },
                  ),
                ),
              ],
            ),
    );
  }
 
  Widget _statItem({
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.white, size: 18),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.75),
            fontSize: 11,
          ),
        ),
      ],
    );
  }
 
  Widget _divider() {
    return Container(
      height: 36,
      width: 0.5,
      color: Colors.white.withOpacity(0.3),
    );
  }
 
  Widget _propertyCard(PropertyModel property) {
    return GestureDetector(
      onTap: () => openDetails(property),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20)),
                  child: property.images.isNotEmpty
                      ? Image.memory(
                          property.images[0],
                          height: 160,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        )
                      : Container(
                          height: 160,
                          width: double.infinity,
                          color: Colors.grey.shade100,
                          child: Icon(
                            Icons.home_outlined,
                            size: 48,
                            color: Colors.grey.shade300,
                          ),
                        ),
                ),
                // Status badge
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: _statusBg(property.status),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      property.status,
                      style: TextStyle(
                        color: _statusColor(property.status),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                // Image count badge
                if (property.images.length > 1)
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.45),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.photo_outlined,
                              color: Colors.white, size: 13),
                          const SizedBox(width: 4),
                          Text(
                            "${property.images.length}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
 
            // Content
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title + rent
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          property.title,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "৳${property.rentPrice.toStringAsFixed(0)}/mo",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: _primaryColor,
                        ),
                      ),
                    ],
                  ),
 
                  const SizedBox(height: 5),
 
                  // Address
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined,
                          size: 13, color: Colors.grey.shade500),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(
                          property.address,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
 
                  const SizedBox(height: 10),
 
                  // Specs row
                  Row(
                    children: [
                      _specChip(Icons.bed_outlined,
                          "${property.bedrooms} bed"),
                      const SizedBox(width: 8),
                      _specChip(Icons.bathtub_outlined,
                          "${property.bathrooms} bath"),
                      const SizedBox(width: 8),
                      _specChip(Icons.category_outlined,
                          property.propertyType),
                    ],
                  ),
 
                  const SizedBox(height: 12),
 
                  // Divider + actions
                  Divider(color: Colors.grey.shade100, height: 1),
                  const SizedBox(height: 10),
 
                  Row(
                    children: [
                      // Edit button
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => editProperty(property),
                          icon: const Icon(Icons.edit_outlined, size: 15),
                          label: const Text("Edit"),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: _primaryColor,
                            side: const BorderSide(
                                color: _primaryColor, width: 1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding:
                                const EdgeInsets.symmetric(vertical: 10),
                            textStyle: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Delete button
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => confirmDelete(property),
                          icon: const Icon(Icons.delete_outline, size: 15),
                          label: const Text("Delete"),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red.shade400,
                            side: BorderSide(
                                color: Colors.red.shade300, width: 1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding:
                                const EdgeInsets.symmetric(vertical: 10),
                            textStyle: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
 
  Widget _specChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: Colors.grey.shade500),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
 
  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: _primaryColor.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.home_outlined,
                size: 48,
                color: _primaryColor.withOpacity(0.6),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "No Properties Yet",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "You haven't added any properties.\nTap the + button to get started.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade500,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}