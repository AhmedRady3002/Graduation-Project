import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:zero_waste/common/model/waste.dart';
import 'package:zero_waste/feat/auth/views/sign_in_page.dart';



class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

 final List<Waste> wastes = wasteTypes;


  Future<Map<String, dynamic>?> _getUserData() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;

    final farmerDoc =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();
    if (farmerDoc.exists) {
      return {
        'type': 'فلاح',
        ...farmerDoc.data()!,
      };
    }

    final factoryDoc =
        await FirebaseFirestore.instance.collection('factories').doc(uid).get();
    if (factoryDoc.exists) {
      return {
        'type': 'مصنع',
        ...factoryDoc.data()!,
      };
    }

    return null;
  }

  Stream<List<Map<String, dynamic>>> _getUserWastes() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      return const Stream.empty();
    }

    return FirebaseFirestore.instance
        .collection('wastes')
        .where('farmerId', isEqualTo: uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }

  String? _getAssetPath(String category) {
    return wastes.firstWhere(
      (waste) => waste.name == category,
      orElse: () => const Waste(name: '', assetPath: ''),
    ).assetPath;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f6f6),
      body: FutureBuilder<Map<String, dynamic>?>(
        future: _getUserData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text("لم يتم العثور على بيانات المستخدم."));
          }

          final data = snapshot.data!;
          final type = data['type'];

          return Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              children: [
                const SizedBox(height: 30),
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.green[200],
                  child: Icon(
                    type == 'فلاح' ? Icons.agriculture : Icons.factory,
                    size: 40,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  data['name'] ?? '',
                  style: const TextStyle(
                      color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text(type, style: const TextStyle(color: Colors.black)),
                const SizedBox(height: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      
                      const SizedBox(height: 12),
                      Expanded(
                        child: StreamBuilder<List<Map<String, dynamic>>>(
                          stream: _getUserWastes(),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState == ConnectionState.waiting) {
                              return const Center(child: CircularProgressIndicator());
                            }
                  
                            final wastesData = snapshot.data ?? [];
                            if (wastesData.isEmpty) {
                              return const Center(child: Text('لا توجد مخلفات مضافة.'));
                            }
                  
                            return ListView.separated(
                              itemCount: wastesData.length,
                              separatorBuilder: (_, __) => const SizedBox(height: 10),
                              itemBuilder: (context, index) {
                                final waste = wastesData[index];
                                final assetPath = _getAssetPath(waste['category'] ?? '');
                  
                                return Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.2),
                                        blurRadius: 6,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      if (assetPath != null && assetPath.isNotEmpty)
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(8),
                                          child: Image.asset(
                                            assetPath,
                                            width: 50,
                                            height: 50,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              waste['category'] ?? '',
                                              style: const TextStyle(
                                                  fontSize: 16, fontWeight: FontWeight.w500),
                                            ),
                                            const SizedBox(height: 4),
                                            Text('الكمية: ${waste['quantity']}'),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                      Center(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                          ),
                          onPressed: () async {
                            await FirebaseAuth.instance.signOut();
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => const SignInPage()),
                            );
                          },
                          child: const Text("تسجيل الخروج",
                              style: TextStyle(color: Colors.white)),
                        ),
                      )
                    ],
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
