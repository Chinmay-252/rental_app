import 'package:flutter/material.dart';
 
const _drawerColor = Color(0xff2196F3);
 
class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});
 
  /// The highlighted "pill" item — white background, blue icon & text.
  Widget activeItem(IconData icon, String title, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                const Icon(Icons.home, color: _drawerColor, size: 22),
                const SizedBox(width: 16),
                Text(
                  title,
                  style: const TextStyle(
                    color: _drawerColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
 
  /// A regular (inactive) item — white icon & text on the blue panel.
  Widget drawerItem(IconData icon, String title, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(30),
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Icon(icon, color: Colors.white, size: 22),
                const SizedBox(width: 16),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
 
  Widget sectionDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Divider(color: Colors.white24, height: 1),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        margin: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _drawerColor,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 28),
 
                // ---------------------------------------------------
                // Brand / profile header
                // ---------------------------------------------------
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.person,
                          size: 28,
                          color: _drawerColor,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Text(
                        "OpenRent",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ],
                  ),
                ),
 
                const SizedBox(height: 28),
 
                // ---------------------------------------------------
                // Primary navigation
                // ---------------------------------------------------
                activeItem(Icons.home, "Home", () {
                  Navigator.pop(context);
                }),
                const SizedBox(height: 6),
                drawerItem(Icons.person, "Profile", () {
                  Navigator.pushNamed(context, '/profile');
                }),
 
                sectionDivider(),
 
                // ---------------------------------------------------
                // Property management
                // ---------------------------------------------------
                drawerItem(Icons.favorite, "Saved Properties", () {
                  Navigator.pushNamed(context, '/saved-properties');
                }),
                const SizedBox(height: 6),
                drawerItem(Icons.add_home, "Add Property", () {
                  Navigator.pushNamed(context, '/add-property');
                }),
                const SizedBox(height: 6),
                drawerItem(Icons.apartment, "My Properties", () {
                  Navigator.pushNamed(context, '/my-properties');
                }),
 
                const Spacer(),
 
                sectionDivider(),
 
                // ---------------------------------------------------
                // Logout
                // ---------------------------------------------------
                drawerItem(Icons.logout, "Logout", () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/login',
                    (route) => false,
                  );
                }),
 
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}