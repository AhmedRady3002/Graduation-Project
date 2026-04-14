import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:zero_waste/common/model/waste.dart';
import 'package:zero_waste/common/utils/app_colors.dart';


class FarmerRequestsPage extends StatelessWidget {
  const FarmerRequestsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    return Scaffold(
      appBar: AppBar(title: const Text('الطلبات الواردة')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('requests')
            .where('receiverId', isEqualTo: uid)
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('حدث خطأ في تحميل الطلبات'));
          }
          final docs = snapshot.data!.docs;
          if (docs.isEmpty) {
            return const Center(child: Text('لا توجد طلبات واردة'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final reqDoc = docs[index];
              final data = reqDoc.data() as Map<String, dynamic>;
              final factoryId = data['senderId'];
              final wasteName = data['waste'] as String? ?? '';
              final requestedQty = data['requestedQuantity'];
              final price = data['offeredPrice'];
              final status = data['status'] as String? ?? '';

              return FutureBuilder<DocumentSnapshot>(
                future: FirebaseFirestore.instance.collection('factories').doc(factoryId).get(),
                builder: (context, facSnap) {
                  if (!facSnap.hasData || !facSnap.data!.exists) return const SizedBox();
                  final fac = facSnap.data!.data() as Map<String, dynamic>;
                  final wasteType = wasteTypes.firstWhere(
                    (w) => w.name == wasteName,
                    orElse: () => wasteTypes.first,
                  );
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        // صورة المخلفات
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            wasteType.assetPath,
                            width: double.infinity,
                            height: 180,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text('المنتج: $wasteName', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                        Text('الكمية المطلوبة: $requestedQty طن'),
                        Text('السعر: $price'),
                        const Divider(height: 24),
                        Text('المصنع: ${fac['name']}', style: Theme.of(context).textTheme.titleSmall),
                        Text('📧 ${fac['email']}'),
                        Text('📞 ${fac['phone']}'),
                        const SizedBox(height: 12),
                        if (status == 'قيد المعالجة')
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(
                                onPressed: () async {
                                  // رفض الطلب: احذف المستند
                                  await FirebaseFirestore.instance.collection('requests').doc(reqDoc.id).delete();
                                },
                                child: const Text('رفض', style: TextStyle(color: Colors.red)),
                              ),
                              const SizedBox(width: 16),
                              ElevatedButton(
                                onPressed: () async {
                                  // قبول الطلب: حدث الكمية أو احذف المنتج
                                  final wasteCol = FirebaseFirestore.instance.collection('wastes');
                                  // إذا كان لدينا wasteId في الطلب
                                  if (data.containsKey('wasteId')) {
                                    final wRef = wasteCol.doc(data['wasteId']);
                                    final wSnap = await wRef.get();
                                    if (wSnap.exists) {
                                      final avail = (wSnap.data()!['quantity'] ?? 0) as double;
                                      final deduct = (data['requestedQuantity'] ?? 0) as double;
                                      if (deduct >= avail) {
                                        await wRef.delete();
                                      } else {
                                        await wRef.update({'quantity': avail - deduct});
                                      }
                                    }
                                  }
                                  await FirebaseFirestore.instance.collection('requests').doc(reqDoc.id).update({'status': 'مقبول'});
                                },
                                      style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,

                // تحديد اللون الخلفي
              ),
                                child: const Text('قبول',                style: TextStyle(color: Colors.black),
),
                              ),
                            ],
                          )
                        else
                          Text('الحالة: $status'),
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