import 'package:flutter/material.dart';

class WithdrawDialog extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onWithdraw;

  const WithdrawDialog({
    super.key,
    required this.controller,
    required this.onWithdraw,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Withdraw Money"),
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
          onPressed: onWithdraw,
          child: const Text("Withdraw"),
        ),
      ],
    );
  }
}