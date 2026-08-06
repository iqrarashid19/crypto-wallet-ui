import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> addMoney({
    required String phone,
    required int amount,
  }) async {
    final user = await _firestore
        .collection("wallet_users")
        .where("phone", isEqualTo: phone)
        .get();

    final userDoc = user.docs.first;

    await userDoc.reference.update({
      "balance": userDoc["balance"] + amount,
    });

    await _firestore.collection("transactions").add({
      "senderPhone": "Admin",
      "receiverName": "Add Money",
      "amount": amount,
      "type": "add_money",
      "createdAt": FieldValue.serverTimestamp(),
    });
  }

  Future<bool> withdrawMoney({
    required String phone,
    required int amount,
  }) async {
    final user = await _firestore
        .collection("wallet_users")
        .where("phone", isEqualTo: phone)
        .get();

    final userDoc = user.docs.first;

    final currentBalance = userDoc["balance"];

    if (amount > currentBalance) {
      return false;
    }

    await userDoc.reference.update({
      "balance": currentBalance - amount,
    });

    await _firestore.collection("transactions").add({
      "senderPhone": phone,
      "receiverName": "Withdraw",
      "amount": amount,
      "type": "withdraw",
      "createdAt": FieldValue.serverTimestamp(),
    });

    return true;
  }
Future<String> sendMoney({
  required String senderPhone,
  required String receiverPhone,
  required int amount,
}) async {
  final receiver = await _firestore
      .collection("wallet_users")
      .where("phone", isEqualTo: receiverPhone)
      .get();

  if (receiver.docs.isEmpty) {
    return "Receiver not found";
  }

  final sender = await _firestore
      .collection("wallet_users")
      .where("phone", isEqualTo: senderPhone)
      .get();

  final senderDoc = sender.docs.first;
  final receiverDoc = receiver.docs.first;

  final senderBalance = senderDoc["balance"];

  if (senderBalance < amount) {
    return "Insufficient Balance";
  }

  await _firestore.runTransaction((transaction) async {
    transaction.update(
      senderDoc.reference,
      {
        "balance": senderBalance - amount,
      },
    );

    transaction.update(
      receiverDoc.reference,
      {
        "balance": receiverDoc["balance"] + amount,
      },
    );
  });

  await _firestore.collection("transactions").add({
    "senderPhone": senderPhone,
    "senderName": senderDoc["name"],
    "receiverPhone": receiverPhone,
    "receiverName": receiverDoc["name"],
    "amount": amount,
    "type": "transfer",
    "status": "success",
    "createdAt": FieldValue.serverTimestamp(),
  });

  return "Success";
}
}