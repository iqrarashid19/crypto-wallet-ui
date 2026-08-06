import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({
    super.key,
    required this.transaction,
    required this.phone,
  });

  final QueryDocumentSnapshot transaction;
  final String phone;

  @override
  Widget build(BuildContext context) {
    final data = transaction.data() as Map<String, dynamic>;

    final type = data["type"] ?? "transfer";
    final receiverName = data["receiverName"] ?? "";
    final senderPhone = data["senderPhone"] ?? "";
    final amount = data["amount"] ?? 0;

    return Dismissible(
      key: Key(transaction.id),
      direction: DismissDirection.endToStart,

      background: Container(
        color: const Color.fromARGB(255, 243, 157, 151),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete, color: Colors.white, size: 30),
      ),

      confirmDismiss: (direction) async {
        return await showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Delete Transaction"),
            content: const Text(
              "Are you sure you want to delete this transaction?",
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context, false);
                },
                child: const Text("Cancel"),
              ),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.pop(context, true);
                },
                child: const Text("Delete"),
              ),
            ],
          ),
        );
      },

      onDismissed: (direction) async {
        await FirebaseFirestore.instance
            .collection("transactions")
            .doc(transaction.id)
            .delete();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Transaction deleted successfully")),
        );
      },

      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.swap_horiz)),

        title: Text(
          type == "add_money"
              ? "Add Money"
              : type == "withdraw"
              ? "Withdraw"
              : receiverName,
        ),

        subtitle: Text("Rs $amount"),

        trailing: Text(
          type == "add_money"
              ? "Added"
              : type == "withdraw"
              ? "Withdrawn"
              : senderPhone == phone
              ? "Sent"
              : "Received",
          style: TextStyle(
            color: type == "add_money"
                ? Colors.blue
                : type == "withdraw"
                ? Colors.orange
                : senderPhone == phone
                ? Colors.red
                : Colors.green,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
