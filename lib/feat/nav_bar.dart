import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:zero_waste/feat/add_product/views/add_product.dart';
import 'package:zero_waste/feat/categories/views/categories_page.dart';
import 'package:zero_waste/feat/home/views/factory_home_page.dart';
import 'package:zero_waste/feat/home/views/farmer_home_page.dart';
import 'package:zero_waste/feat/profile/views/profile_page.dart';
import 'package:zero_waste/feat/requests/views/requests_page.dart';

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _currentIndex = 0;
  String? accountType;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchAccountType();
  }

  Future<void> fetchAccountType() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    try {
      final farmerDoc =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();

      if (farmerDoc.exists) {
        setState(() {
          accountType = 'فلاح';
          isLoading = false;
        });
        return;
      }

      final factoryDoc =
          await FirebaseFirestore.instance.collection('factories').doc(uid).get();

      if (factoryDoc.exists) {
        setState(() {
          accountType = 'مصنع';
          isLoading = false;
        });
        return;
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

@override
Widget build(BuildContext context) {
  
  
  if (isLoading) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }

  final List<Widget> pages = [
    accountType == 'فلاح'?const FarmerRequestsPage():const FactoryHomePage(),

   if(accountType != 'فلاح') const RequestsPage(),
    accountType == 'فلاح'
        ? const AddWastePage()
        : const CategoriesPage(),
    const ProfilePage(),
  ];

  return Scaffold(
    body: pages[_currentIndex],
    bottomNavigationBar: BottomNavigationBar(
      currentIndex: _currentIndex,
      selectedItemColor: Colors.green,
      unselectedItemColor: Colors.grey,
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
      },
      items:  [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'الرئيسية',
        ),
    if(accountType != 'فلاح')    const BottomNavigationBarItem(
          icon: Icon(Icons.swap_horiz),
          label: 'الطلبات',
        ),
        BottomNavigationBarItem(
          icon: Icon(    accountType == 'فلاح'
        ?Icons.add:Icons.category),
          label: 'اضافة',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'الملف الشخصي',
        ),
      ],
    ),
  );
}
}