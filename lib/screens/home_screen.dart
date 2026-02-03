import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'add_rent_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final box = Hive.box('rents');

  @override
  Widget build(BuildContext context) {
    final rents = box.values.toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Rent Manager")),

      body: rents.isEmpty
          ? const Center(child: Text("No rents added"))
          : ListView.builder(
              itemCount: rents.length,
              itemBuilder: (context, index) {
                final r = rents[index];

                return ListTile(
                  title: Text(r['tenantName']),
                  subtitle: Text("₹${r['amount']} • Due ${r['dueDay']}"),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddRentScreen()),
          ).then((_) => setState(() {}));
        },
      ),
    );
  }
}
