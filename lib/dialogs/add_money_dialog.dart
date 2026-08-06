import 'package:flutter/material.dart';
class AddMoneyDialog extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onAdd;

  const AddMoneyDialog({
    super.key,
    required this.controller,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Add Money"),
      content: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          hintText: "Enter Amount",
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: onAdd,
          child: const Text("Add"),
        ),
      ],
    );
  }
}