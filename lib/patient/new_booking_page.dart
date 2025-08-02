import 'package:flutter/material.dart';

class NewBookingPage extends StatefulWidget {
  final void Function(String name, String date) onAddBooking;

  const NewBookingPage({super.key, required this.onAddBooking});

  @override
  State<NewBookingPage> createState() => _NewBookingPageState();
}

class _NewBookingPageState extends State<NewBookingPage> {
  final TextEditingController _testController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();

  @override
  void dispose() {
    _testController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_testController.text.isEmpty || _dateController.text.isEmpty) return;

    widget.onAddBooking(_testController.text, _dateController.text);

    _testController.clear();
    _dateController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Booking added successfully")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("New Test Booking")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Schedule a New Test",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            TextFormField(
              controller: _testController,
              decoration: const InputDecoration(
                labelText: "Test Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _dateController,
              decoration: const InputDecoration(
                labelText: "Preferred Date",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.add),
                label: const Text("Submit Booking"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
