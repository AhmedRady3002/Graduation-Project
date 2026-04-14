import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:zero_waste/common/model/waste.dart';

class RequestsPage extends StatelessWidget {
  const RequestsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    return Scaffold(
      appBar: AppBar(title: const Text('صفحة الطلبات')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('requests')
            .where('senderId', isEqualTo: uid)
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('حدث خطأ في تحميل الطلبات'));
          }
          final requests = snapshot.data!.docs;
          if (requests.isEmpty) {
            return const Center(child: Text('لا توجد طلبات مرسلة'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: requests.length,
            itemBuilder: (context, index) {
              final req = requests[index].data() as Map<String, dynamic>;
              final status = req['status'] ?? 'غير معروف';
              final wasteName = req['waste'] ?? 'غير محدد';
              final qty = req['requestedQuantity'] ?? 0;
              final price = req['offeredPrice'] ?? 0;
              final receiverId = req['receiverId'];

              return FutureBuilder<DocumentSnapshot>(
                future: FirebaseFirestore.instance
                    .collection('users')
                    .doc(receiverId)
                    .get(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData || !snapshot.data!.exists) {
                    return const SizedBox();
                  }
                  final farmer = snapshot.data!.data() as Map<String, dynamic>;
                  final wasteType = wasteTypes.firstWhere(
                      (w) => w.name == wasteName,
                      orElse: () => wasteTypes.first);
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(wasteType.assetPath,
                                height: 150,
                                width: double.infinity,
                                fit: BoxFit.cover),
                            const SizedBox(height: 8),
                            Text('المنتج: $wasteName'),
                            Text('الكمية المطلوبة: $qty طن'),
                            Text('السعر: $price'),
                            Text('الحالة: $status'),
                            const Divider(),
                            Row(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                        width: 200,
                                        child:
                                            Text('الفلاح: ${farmer['name']}')),
                                    IconButton(
                                      icon: const Icon(Icons.phone,
                                          color: Colors.white),
                                      onPressed: () {
                                        final phone = farmer['phone'];
                                        if (phone != null &&
                                            phone.toString().isNotEmpty) {
                                          final uri = Uri.parse('tel:$phone');
                                          launchUrl(uri);
                                        }
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ]),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
