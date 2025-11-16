import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ecommerce_app/screens/auth_wrapper.dart';
import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:ecommerce_app/providers/product_provider.dart';

// Changed all colors to light blue shades
const Color kRichBlack = Color(0xFF1D1F24); // Keeping as is, optional
const Color kPurple = Color(0xFFADD8E6); // Light Blue
const Color kLightBrown = Color(0xFFADD8E6); // Light Blue (replaced)
const Color kPink = Color(0xFFADD8E6); // Light Blue (replaced)

Future<void> main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final cartProvider = CartProvider();

  cartProvider.initializeAuthListener();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()..fetchProducts()),
      ],
      child: const MyApp(),
    ),
  );


  FlutterNativeSplash.remove();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'eCommerce App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: kPurple,
          brightness: Brightness.light,
          primary: kPurple,
          onPrimary: Colors.lightBlueAccent[100], // Light Blue Accent
          secondary: kLightBrown,
          background: kPink,
        ),
        useMaterial3: true,

        scaffoldBackgroundColor: kPink,

        textTheme: GoogleFonts.latoTextTheme(
          Theme.of(context).textTheme,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kPurple,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          // existing properties...
          hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)), // for placeholder text
          labelStyle: TextStyle(color: Colors.white), // for labels
        ),
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: Colors.white, // cursor color
        ),

        cardTheme: CardThemeData(
          elevation: 1,
          color: Colors.white70,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          clipBehavior: Clip.antiAlias,
        ),

        appBarTheme: AppBarTheme(
          backgroundColor: Colors.lightBlue[100], // Light Blue
          foregroundColor: kRichBlack,
          elevation: 0,
          centerTitle: true,
        ),
      ),

      home: const AuthWrapper(),
    );
  }
}