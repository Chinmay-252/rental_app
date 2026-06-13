import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/home_screen.dart';
import 'screens/add_property_screen.dart';
import 'screens/saved_properties_screen.dart';
import 'screens/profile_screen.dart';
// import 'screens/map_screen.dart';
import 'screens/all_properties_screen.dart';
import 'screens/my_properties_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const OpenRentApp());
}

class OpenRentApp extends StatelessWidget {
  const OpenRentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'OpenRent',

      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),

      initialRoute: '/',

      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/home': (context) => const HomeScreen(),
        '/add-property': (context) => const AddPropertyScreen(),
        '/saved-properties': (context) => const SavedPropertiesScreen(),

        // '/map': (context) => const MapScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/all-properties': (context) => const AllPropertiesScreen(),
        '/my-properties': (context) => const MyPropertiesScreen(),
      },
    );
  }
}
