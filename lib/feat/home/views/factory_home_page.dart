import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:zero_waste/common/model/waste.dart';
import 'package:zero_waste/common/widgets/app_button.dart';
import 'package:zero_waste/feat/home/views/farmer_home_page.dart';
import 'package:zero_waste/common/utils/app_colors.dart';


Future<void> _makePhoneCall(String phoneNumber) async {
  final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
  if (await canLaunchUrl(launchUri)) {
    await launchUrl(launchUri);
  } else {
    throw 'لا يمكن الاتصال بهذا الرقم';
  }
}
class FactoryHomePage extends StatelessWidget {
  const FactoryHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مخلفات الفلاحين'),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('wastes')
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('حدث خطأ في تحميل البيانات'));
          }

          final docs = snapshot.data!.docs;
          if (docs.isEmpty) {
            return const Center(child: Text('لا توجد مخلفات حالياً'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final data = docs[index].data() as Map<String, dynamic>;
              final categoryName = data['category'] as String? ?? '';
              final wasteType = wasteTypes.firstWhere(
                (w) => w.name == categoryName,
                orElse: () => wasteTypes.first,
              );
              final imagePath = wasteType.assetPath;
              final farmerId = data['farmerId'];

              return FutureBuilder<DocumentSnapshot>(
                future: FirebaseFirestore.instance
                    .collection('users')
                    .doc(farmerId)
                    .get(),
                builder: (context, userSnapshot) {
                  if (!userSnapshot.hasData || !userSnapshot.data!.exists) {
                    return const SizedBox();
                  }

                  final userData =
                      userSnapshot.data!.data() as Map<String, dynamic>;

                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              imagePath,
                              width: double.infinity,
                              height: 200,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: 200,
                                child: Text(
                                  userData['name'] ?? '',
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(
                                      overflow: TextOverflow.ellipsis,
                                      
                                        fontWeight: FontWeight.bold),
                                ),
                              ),
                        IconButton(
  icon: const Icon(Icons.phone),
  onPressed: () {
    final String phoneNumber = userData['phone'] ?? ''; 
    _makePhoneCall(phoneNumber);
  },
)



                            ],
                          ),
                          const SizedBox(height: 8),
                          Text('📍 ${userData['address'] ?? ''}'),
                          Text('📧 ${userData['email'] ?? ''}'),
                          const SizedBox(height: 12),
                          // نوع المخلفات والكمية بوضوح أكبر
                          Text(
                            'نوع المخلفات: $categoryName',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'الكمية المتوفرة: ${data['quantity'] ?? ''} طن',
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerRight,
                            child: AppButton(
                              label: 'طلب',
                              onPressed: () => showRequestDialog(
                                context,
                                data,
                                userData,
                                farmerId,
                              ),
                            ),
                          ),
                        ],
                      ),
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

  void showRequestDialog(
    BuildContext context,
    Map<String, dynamic> wasteData,
    Map<String, dynamic> farmerData,
    String farmerId,
  ) {
    final TextEditingController quantityController = TextEditingController();
    final TextEditingController priceController = TextEditingController();
    final uid = FirebaseAuth.instance.currentUser?.uid;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('طلب من ${farmerData['name']}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('نوع المخلفات: ${wasteData['category']}'),
              const SizedBox(height: 12),
              TextField(
                controller: quantityController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: AppColors.primary)),
                  labelText: 'الكمية المطلوبة (طن)',
                  labelStyle: const TextStyle(color: Colors.black),
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      borderSide: BorderSide(color: AppColors.primary)),
                  labelText: 'السعر المقترح',
                  labelStyle: TextStyle(color: Colors.black),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () async {
                final double availableQuantity =
                    double.tryParse('${wasteData['quantity']}') ?? 0;
                final double requestedQuantity =
                    double.tryParse(quantityController.text) ?? 0;
                final double price = double.tryParse(priceController.text) ?? 0;

                if (requestedQuantity <= 0 ||
                    requestedQuantity > availableQuantity ||
                    price <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('يرجى إدخال كمية وسعر صالحين')),
                  );
                  return;
                }

              await FirebaseFirestore.instance.collection('requests').add({
  'senderId': uid,
  'receiverId': farmerId,
  'senderType': 'مصنع',
  'receiverType': 'فلاح',
  'factory': FirebaseAuth.instance.currentUser?.email ?? '',
  'waste': wasteData['category'],
    'wasteId': wasteData['id'],

  'requestedQuantity': requestedQuantity,
  'offeredPrice': price,
  'status': 'قيد المعالجة',
  'createdAt': FieldValue.serverTimestamp(),
  'farmerPhone': farmerData['phone'],  // إضافة رقم الهاتف
});


                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,

                // تحديد اللون الخلفي
              ),
              child: const Text(
                'إرسال الطلب',
                style: TextStyle(color: Colors.black),
              ),
            ),
          ],
        );
      },
    );
  }
}
