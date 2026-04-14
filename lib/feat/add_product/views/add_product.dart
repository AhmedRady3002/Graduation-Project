import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:zero_waste/common/utils/build_context_x.dart';
import 'package:zero_waste/common/model/waste.dart';

class AddWastePage extends StatefulWidget {
  const AddWastePage({super.key});

  @override
  State<AddWastePage> createState() => _AddWastePageState();
}

class _AddWastePageState extends State<AddWastePage> {
  Waste? selectedWaste;
  final TextEditingController quantityController =
      TextEditingController(text: '1');
  bool isLoading = false;

  Future<void> _submitWaste() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null ||
        selectedWaste == null ||
        quantityController.text.isEmpty) return;

    final quantity = double.tryParse(quantityController.text);
    if (quantity == null) return;

    setState(() => isLoading = true);

    final wasteId = FirebaseFirestore.instance.collection('wastes').doc().id;

    await FirebaseFirestore.instance.collection('wastes').doc(wasteId).set({
      'id': wasteId,
      'category': selectedWaste!.name,
      'quantity': quantity,
      'farmerId': user.uid,
      'createdAt': FieldValue.serverTimestamp(),
    });

    setState(() {
      isLoading = false;
      selectedWaste = null;
      quantityController.text = '1';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تمت إضافة المخلفات بنجاح')),
    );
  }

  void _incrementQuantity() {
    final current = double.tryParse(quantityController.text) ?? 0;
    quantityController.text = (current + 1).toString();
    setState(() {});
  }

  void _decrementQuantity() {
    final current = double.tryParse(quantityController.text) ?? 0;
    if (current > 0) {
      quantityController.text = (current - 1).toString();
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xfff6f6f6),
        body: Column(children: [
          Image.asset(
            'assets/logo_rb.png',
            height: 250,
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: context.colorScheme.primary,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 30),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey[100],
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<Waste>(
                          isExpanded: true,
                          value: selectedWaste,
                          hint: const Text('اختر نوع المخلفات'),
                          items: wasteTypes.map((waste) {
                            return DropdownMenuItem(
                              value: waste,
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.asset(waste.assetPath,
                                        width: 40,
                                        height: 40,
                                        fit: BoxFit.cover),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(child: Text(waste.name)),
                                ],
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedWaste = value;
                            });
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    const SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.grey[100],
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: _decrementQuantity,
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          Expanded(
                            child: TextField(
                              controller: quantityController,
                              textAlign: TextAlign.center,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                      decimal: true),
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                              ),
                              onChanged: (_) => setState(() {}),
                            ),
                          ),
                          IconButton(
                            onPressed: _incrementQuantity,
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    Center(
                      child: isLoading
                          ? const CircularProgressIndicator()
                          : ElevatedButton.icon(
                              onPressed: _submitWaste,
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 30, vertical: 14),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                              ),
                              icon: Icon(Icons.add,
                                  color: context.colorScheme.primary),
                              label: const Text(
                                'إضافة',
                                style: TextStyle(
                                    fontSize: 16, color: Colors.black),
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ]));
  }
}
