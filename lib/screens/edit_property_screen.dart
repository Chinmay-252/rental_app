import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../models/property_model.dart';
import '../data/app_data.dart';
import 'package:image_picker/image_picker.dart';
 
const _primaryColor = Color(0xFF2563EB);
const _bgColor = Color(0xFFF4F6FA);

class EditPropertyScreen extends StatefulWidget {
  final PropertyModel property;

  const EditPropertyScreen({super.key, required this.property});

  @override
  State<EditPropertyScreen> createState() => _EditPropertyScreenState();
}

class _EditPropertyScreenState extends State<EditPropertyScreen> {
  late TextEditingController titleController;
  late TextEditingController addressController;
  late TextEditingController descriptionController;
  late TextEditingController rentController;
  late TextEditingController bedroomController;
  late TextEditingController bathroomController;
  late TextEditingController ownerNameController;
  late TextEditingController ownerPhoneController;
  late TextEditingController cityController;
  late TextEditingController areaController;
  late TextEditingController houseSizeController;
  late TextEditingController floorController;
 
  List<Uint8List> selectedImages = [];
 
  late String category;
  late String propertyType;
  late String status;
  late bool parkingAvailable;
 
  @override
  void initState() {
    super.initState();
 
    titleController = TextEditingController(text: widget.property.title);
    addressController = TextEditingController(text: widget.property.address);
    descriptionController = TextEditingController(text: widget.property.description);
    rentController = TextEditingController(text: widget.property.rentPrice.toString());
    bedroomController = TextEditingController(text: widget.property.bedrooms.toString());
    bathroomController = TextEditingController(text: widget.property.bathrooms.toString());
    ownerNameController = TextEditingController(text: widget.property.ownerName);
    ownerPhoneController = TextEditingController(text: widget.property.ownerPhone);
    cityController = TextEditingController(text: widget.property.city);
    areaController = TextEditingController(text: widget.property.area);
    houseSizeController = TextEditingController(text: widget.property.houseSize);
    floorController = TextEditingController(text: widget.property.floorNumber);
 
    category = widget.property.category;
    propertyType = widget.property.propertyType;
    status = widget.property.status;
    parkingAvailable = widget.property.parkingAvailable;
    selectedImages = List.from(widget.property.images);
  }
 
  @override
  void dispose() {
    titleController.dispose();
    addressController.dispose();
    descriptionController.dispose();
    rentController.dispose();
    bedroomController.dispose();
    bathroomController.dispose();
    ownerNameController.dispose();
    ownerPhoneController.dispose();
    cityController.dispose();
    areaController.dispose();
    houseSizeController.dispose();
    floorController.dispose();
    super.dispose();
  }
 
  Future<void> pickImages() async {
    final picked = await ImagePicker().pickMultiImage();
    if (picked.isNotEmpty) {
      for (var img in picked) {
        selectedImages.add(await img.readAsBytes());
      }
      setState(() {});
    }
  }
 
  void save() {
    final updated = PropertyModel(
      id: widget.property.id,
      title: titleController.text,
      address: addressController.text,
      description: descriptionController.text,
      images: selectedImages,
      category: category,
      rentPrice: double.tryParse(rentController.text) ?? 0,
      bedrooms: int.tryParse(bedroomController.text) ?? 0,
      bathrooms: int.tryParse(bathroomController.text) ?? 0,
      ownerName: ownerNameController.text,
      ownerPhone: ownerPhoneController.text,
      propertyType: propertyType,
      city: cityController.text,
      area: areaController.text,
      houseSize: houseSizeController.text,
      floorNumber: floorController.text,
      parkingAvailable: parkingAvailable,
      status: status,
      createdTime: widget.property.createdTime,
      updatedTime: DateTime.now(),
      isAvailable: widget.property.isAvailable,
      isFavorite: widget.property.isFavorite,
    );
 
    AppData.updateProperty(updated);
    Navigator.pop(context);
  }
 
  // -----------------------------------------------------------------------
  // Reusable widgets (same style as AddPropertyScreen)
  // -----------------------------------------------------------------------
 
  Widget sectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _primaryColor.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: _primaryColor, size: 20),
              ),
              const SizedBox(width: 10),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.grey.shade800,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }
 
  Widget field(
    String text,
    TextEditingController controller, {
    IconData? icon,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        style: const TextStyle(fontSize: 15),
        decoration: InputDecoration(
          labelText: text,
          prefixIcon: icon != null
              ? Icon(icon, size: 20, color: Colors.grey.shade500)
              : null,
          filled: true,
          fillColor: _bgColor,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: _primaryColor, width: 1.5),
          ),
          labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
        ),
      ),
    );
  }
 
  Widget dropdownField<T>({
    required String label,
    required T value,
    required List<T> items,
    required void Function(T) onChanged,
    IconData? icon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: DropdownButtonFormField<T>(
        value: value,
        items: items
            .map((e) => DropdownMenuItem(
                  value: e,
                  child: Text(e.toString()),
                ))
            .toList(),
        onChanged: (v) {
          if (v != null) onChanged(v);
        },
        icon: const Icon(Icons.keyboard_arrow_down_rounded),
        style: const TextStyle(fontSize: 15, color: Colors.black87),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: icon != null
              ? Icon(icon, size: 20, color: Colors.grey.shade500)
              : null,
          filled: true,
          fillColor: _bgColor,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: _primaryColor, width: 1.5),
          ),
          labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
        ),
      ),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(
        title: const Text(
          "Edit Property",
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
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ----------------------------------------------------------------
            // Image picker
            // ----------------------------------------------------------------
            GestureDetector(
              onTap: pickImages,
              child: Container(
                height: 220,
                width: double.infinity,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: selectedImages.isEmpty
                    ? Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              _primaryColor.withOpacity(0.06),
                              _primaryColor.withOpacity(0.02),
                            ],
                          ),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: _primaryColor.withOpacity(0.08),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.add_photo_alternate_outlined,
                                  size: 36,
                                  color: _primaryColor,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                "Tap to upload images",
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : Stack(
                        children: [
                          ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: selectedImages.length,
                            itemBuilder: (context, index) {
                              return Container(
                                margin: const EdgeInsets.all(8),
                                width: 180,
                                child: Stack(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(16),
                                      child: Image.memory(
                                        selectedImages[index],
                                        fit: BoxFit.cover,
                                        width: 180,
                                        height: 220,
                                      ),
                                    ),
                                    Positioned(
                                      right: 8,
                                      top: 8,
                                      child: GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            selectedImages.removeAt(index);
                                          });
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(6),
                                          decoration: BoxDecoration(
                                            color:
                                                Colors.black.withOpacity(0.45),
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(
                                            Icons.close,
                                            color: Colors.white,
                                            size: 18,
                                          ),
                                        ),
                                      ),
                                    ),
                                    if (index == 0)
                                      Positioned(
                                        left: 8,
                                        bottom: 8,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: _primaryColor,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: const Text(
                                            "Cover",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              );
                            },
                          ),
                          Positioned(
                            right: 12,
                            top: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.45),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.add,
                                      color: Colors.white, size: 16),
                                  SizedBox(width: 4),
                                  Text(
                                    "Add more",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
            ),
 
            const SizedBox(height: 18),
 
            // ----------------------------------------------------------------
            // Basic Information
            // ----------------------------------------------------------------
            sectionCard(
              title: "Basic Information",
              icon: Icons.home_outlined,
              children: [
                field("Property Title", titleController,
                    icon: Icons.drive_file_rename_outline),
                field("Description", descriptionController,
                    icon: Icons.notes_outlined, maxLines: 3),
                dropdownField<String>(
                  label: "Category",
                  value: category,
                  items: const ["House", "Apartment", "Villa", "Hotel"],
                  icon: Icons.apartment_outlined,
                  onChanged: (v) => setState(() => category = v),
                ),
                dropdownField<String>(
                  label: "Property Type",
                  value: propertyType,
                  items: const ["Family", "Bachelor"],
                  icon: Icons.group_outlined,
                  onChanged: (v) => setState(() => propertyType = v),
                ),
              ],
            ),
 
            // ----------------------------------------------------------------
            // Location
            // ----------------------------------------------------------------
            sectionCard(
              title: "Location",
              icon: Icons.location_on_outlined,
              children: [
                field("Address", addressController, icon: Icons.map_outlined),
                field("City", cityController,
                    icon: Icons.location_city_outlined),
                field("Area", areaController,
                    icon: Icons.holiday_village_outlined),
              ],
            ),
 
            // ----------------------------------------------------------------
            // Specifications
            // ----------------------------------------------------------------
            sectionCard(
              title: "Specifications",
              icon: Icons.square_foot_outlined,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: field("House Size", houseSizeController,
                          icon: Icons.square_foot_outlined),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: field("Floor Number", floorController,
                          icon: Icons.layers_outlined),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: field("Bedrooms", bedroomController,
                          icon: Icons.bed_outlined,
                          keyboardType: TextInputType.number),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: field("Bathrooms", bathroomController,
                          icon: Icons.bathtub_outlined,
                          keyboardType: TextInputType.number),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: _bgColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: SwitchListTile(
                    title: const Text(
                      "Parking Available",
                      style:
                          TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                    secondary: Icon(Icons.local_parking_outlined,
                        color: Colors.grey.shade500),
                    activeColor: _primaryColor,
                    value: parkingAvailable,
                    onChanged: (v) => setState(() => parkingAvailable = v),
                  ),
                ),
              ],
            ),
 
            // ----------------------------------------------------------------
            // Pricing & Status
            // ----------------------------------------------------------------
            sectionCard(
              title: "Pricing & Status",
              icon: Icons.payments_outlined,
              children: [
                field("Monthly Rent", rentController,
                    icon: Icons.currency_exchange,
                    keyboardType: TextInputType.number),
                dropdownField<String>(
                  label: "Status",
                  value: status,
                  items: const ["Pending", "Approved", "Rented"],
                  icon: Icons.flag_outlined,
                  onChanged: (v) => setState(() => status = v),
                ),
              ],
            ),
 
            // ----------------------------------------------------------------
            // Owner Information
            // ----------------------------------------------------------------
            sectionCard(
              title: "Owner Information",
              icon: Icons.person_outline,
              children: [
                field("Owner Name", ownerNameController,
                    icon: Icons.badge_outlined),
                field("Owner Phone", ownerPhoneController,
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone),
              ],
            ),
 
            const SizedBox(height: 8),
 
            // ----------------------------------------------------------------
            // Save button
            // ----------------------------------------------------------------
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryColor,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  "Save Changes",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ),
 
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
