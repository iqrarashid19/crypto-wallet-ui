import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto_wallet_ui/widgets/action_button.dart';
import 'package:crypto_wallet_ui/widgets/wallet_actions.dart';

class WalletCard extends StatelessWidget {
  const WalletCard({
    super.key,
    required this.userStream,
    required this.onAddMoney,
    required this.onWithdraw,
    required this.onSend,
    required this.onReceive,
  });

  final Stream<QuerySnapshot> userStream;
  final VoidCallback onAddMoney;
  final VoidCallback onWithdraw;
  final VoidCallback onSend;
  final VoidCallback onReceive;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: const LinearGradient(
            colors: [
              Color.fromARGB(255, 42, 22, 70),
              Color.fromARGB(255, 126, 107, 163),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.deepPurple.withOpacity(.25),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: StreamBuilder<QuerySnapshot>(
                    stream: userStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                        return const Text("User not found");
                      }

                      final userData = snapshot.data!.docs.first;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            userData["name"],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Row(
                            children: [
                              Text(
                                "\$${userData["balance"]}",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              const SizedBox(width: 10),

                              const Chip(
                                backgroundColor: Color(0xff88F29A),
                                label: Text(
                                  "+11.09%",
                                  style: TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                ),

                Container(
                  height: 62,
                  width: 62,
                  decoration: const BoxDecoration(
                    color: Colors.orange,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.currency_bitcoin,
                    color: Colors.white,
                    size: 38,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            WalletActions(
              onAddMoney: onAddMoney,
              onWithdraw: onWithdraw,
              onSend: onSend,
              onReceive: onReceive,
            ),
          ],
        ),
      ),
    );
  }
}
