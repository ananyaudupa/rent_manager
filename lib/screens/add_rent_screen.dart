import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

class AddRentScreen extends StatefulWidget {
  const AddRentScreen({super.key});

  @override
  State<AddRentScreen> createState() => _AddRentScreenState();
}

class _AddRentScreenState extends State<AddRentScreen> {
  final name = TextEditingController();
  final room = TextEditingController();
  final amount = TextEditingController();
  int day = 1;

  final box = Hive.box('rents');
  final uuid = const Uuid();

  void save() {
    box.add({
      'id': uuid.v4(),
      'tenantName': name.text,
      'roomNo': room.text,
      'amount': double.parse(amount.text),
      'dueDay': day,
      'paid': false,
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Rent")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: "Tenant")),
            TextField(controller: room, decoration: const InputDecoration(labelText: "Room")),
            TextField(controller: amount, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Amount")),

            DropdownButton<int>(
              value: day,
              items: List.generate(31, (i) => i + 1)
                  .map((d) => DropdownMenuItem(value: d, child: Text("Due day: $d")))
                  .toList(),
              onChanged: (v) => setState(() => day = v!),
            ),

            ElevatedButton(onPressed: save, child: const Text("Save"))
          ],
        ),
      ),
    );
  }
}
