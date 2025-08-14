 // ✅ fixed spelling
import 'package:favorite_app/Bindings/initital.binding.dart';
import 'package:favorite_app/Views/home.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Favorite Users',
      debugShowCheckedModeBanner: false,
      initialBinding: InitialBinding(), // ✅ MUST BE HERE
      home: HomePageWrapper(), // 👈 NEW WRAPPER
    );
  }
}
class HomePageWrapper extends StatelessWidget {
  const HomePageWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // 100ms delay se HomePage load hoga
    return FutureBuilder(
      future: Future.delayed(const Duration(milliseconds: 50)),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return HomePage(); // ✅ Real page yahan se chalu hoga
        } else {
          return const Center(
            child: CircularProgressIndicator(),
          ); // ⏳ Loader jab tak wait ho
        }
      },
    );
  }
}
