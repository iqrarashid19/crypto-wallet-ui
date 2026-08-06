import 'package:flutter/material.dart';
import 'package:crypto_wallet_ui/widgets/action_button.dart';

class WalletActions extends StatelessWidget {
  const WalletActions({
    super.key,
    required this.onAddMoney,
    required this.onWithdraw,
    required this.onSend,
    required this.onReceive,
  });

  final VoidCallback onAddMoney;
  final VoidCallback onWithdraw;
  final VoidCallback onSend;
  final VoidCallback onReceive;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        ActionButton(
          icon: Icons.add,
          title: "Add Money",
          onTap: onAddMoney,
        ),

        ActionButton(
          icon: Icons.arrow_upward,
          title: "Withdraw",
          onTap: onWithdraw,
        ),

        ActionButton(
          icon: Icons.arrow_forward,
          title: "Send",
          onTap: onSend,
        ),

        ActionButton(
          icon: Icons.arrow_downward,
          title: "Receive",
          onTap: onReceive,
        ),
      ],
    );
  }
}