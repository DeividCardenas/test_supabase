import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:users/core/config/app_config.dart';
import 'package:users/presentation/pages/home_page.dart';
import 'package:users/controllers/user_controller.dart';
import 'package:users/data/repositories/user_repository.dart';

const supabaseUrl = 'https://vgnacmsipvjxuazuvfyd.supabase.co';
const supabaseKey = String.fromEnvironment('eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZnbmFjbXNpcHZqeHVhenV2ZnlkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTkxODM0NjUsImV4cCI6MjA3NDc1OTQ2NX0.avPXeOA4hzwxSnmGA6JRNhIWGke4LKPxOrz4U-oUki4');

Future<void> main() async {
  await Supabase.initialize(url: supabaseUrl, anonKey: supabaseKey);

  final supabaseClient = Supabase.instance.client;

  Get.put(UserRepository(supabaseClient));
  Get.put(UserController(repository: Get.find()));

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Supabase Flutter App',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        useMaterial3: false,
      ),
      home: HomePage(),
    );
  }
}
