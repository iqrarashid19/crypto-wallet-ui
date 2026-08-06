import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto_wallet_ui/screens/unlock.dart';
import 'package:crypto_wallet_ui/screens/send_money.dart';
import 'package:crypto_wallet_ui/screens/profile_screen.dart';
import 'package:crypto_wallet_ui/widgets/wallet_card.dart';
import 'package:crypto_wallet_ui/widgets/transaction_tile.dart';
import 'package:crypto_wallet_ui/dialogs/add_money_dialog.dart';
import 'package:crypto_wallet_ui/dialogs/withdraw_dialog.dart';
import 'package:crypto_wallet_ui/services/firestore_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.phone});
  final String phone;
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Stream<QuerySnapshot> getUserData() {
    return FirebaseFirestore.instance
        .collection("wallet_users")
        .where("phone", isEqualTo: widget.phone)
        .snapshots();
  }

  final TextEditingController addMoneyController = TextEditingController();
  final TextEditingController withdrawController = TextEditingController();
  final FirestoreService firestoreService = FirestoreService();
  Future<void> addMoney() async {
    if (addMoneyController.text.trim().isEmpty) return;

    final amount = int.parse(addMoneyController.text.trim());

    await firestoreService.addMoney(phone: widget.phone, amount: amount);

    if (!mounted) return;

    Navigator.pop(context);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Money Added Successfully")));

    addMoneyController.clear();
  }

  Future<void> withdrawMoney() async {
    if (withdrawController.text.trim().isEmpty) return;

    final amount = int.parse(withdrawController.text.trim());

    final success = await firestoreService.withdrawMoney(
      phone: widget.phone,
      amount: amount,
    );

    if (!mounted) return;

    if (!success) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Insufficient Balance")));
      return;
    }

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Money Withdraw Successfully")),
    );

    withdrawController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 96, 110, 185),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProfileScreen(phone: widget.phone),
                        ),
                      );
                    },
                    icon: const Icon(Icons.person, color: Colors.black),
                  ),
                  const SizedBox(width: 50),
                  const Text(
                    "Bitcoin (BTC)",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                ],
              ),
              const SizedBox(height: 2),
              WalletCard(
                userStream: getUserData(),

                onAddMoney: () async {
                  final verified = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => UnlockScreen(phone: widget.phone),
                    ),
                  );

                  if (verified == true) {
                    showDialog(
                      context: context,
                      builder: (_) => AddMoneyDialog(
                        controller: addMoneyController,
                        onAdd: addMoney,
                      ),
                    );
                  }
                },

                onWithdraw: () async {
                  final verified = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => UnlockScreen(phone: widget.phone),
                    ),
                  );

                  if (verified == true) {
                    showDialog(
                      context: context,
                      builder: (_) => WithdrawDialog(
                        controller: withdrawController,
                        onWithdraw: withdrawMoney,
                      ),
                    );
                  }
                },

                onSend: () async {
                  final verified = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => UnlockScreen(phone: widget.phone),
                    ),
                  );

                  if (verified == true) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SendMoneyScreen(phone: widget.phone),
                      ),
                    );
                  }
                },

                onReceive: () {},
              ),

              const SizedBox(height: 2),

              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(30),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      "Transaction History",

                      style: TextStyle(
                        fontSize: 20,

                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    StreamBuilder<QuerySnapshot>(
                      stream: FirebaseFirestore.instance
                          .collection("transactions")
                          .orderBy("createdAt", descending: true)
                          .snapshots(),

                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        return ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: snapshot.data!.docs.length,
                          itemBuilder: (context, index) {
                            final transaction = snapshot.data!.docs[index];
                            return TransactionTile(
                              transaction: transaction,
                              phone: widget.phone,
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
