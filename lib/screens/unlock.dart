import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto_wallet_ui/widgets/number_button.dart';
class UnlockScreen extends StatefulWidget {
  const UnlockScreen({
    super.key,
    required this.phone,
  });

  final String phone;

  @override
  State<UnlockScreen> createState() => _UnlockScreenState();
}

class _UnlockScreenState extends State<UnlockScreen> {
  final TextEditingController pinController = TextEditingController();

  Future<void> verifyPin() async {
    final user = await FirebaseFirestore.instance
        .collection("wallet_users")
        .where("phone", isEqualTo: widget.phone)
        .get();

    if (user.docs.isEmpty) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("User not found"),
        ),
      );
      return;
    }

    final userData = user.docs.first;

    if (userData["pin"] == pinController.text.trim()) {
      Navigator.pop(context, true);
    } else {
      pinController.clear();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Incorrect PIN"),
        ),
      );

      setState(() {});
    }
  }

  void enterPin(String number) {
    if (pinController.text.length >= 4) return;

    setState(() {
      pinController.text += number;
    });

    if (pinController.text.length == 4) {
      verifyPin();
    }
  }

  void deletePin() {
    if (pinController.text.isEmpty) return;

    setState(() {
      pinController.text = pinController.text.substring(
        0,
        pinController.text.length - 1,
      );
    });
  }

  Widget pinDot(int index) {
    bool filled = pinController.text.length > index;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      width: 18,
      height: 18,
      decoration: BoxDecoration(
        color: filled ? Colors.white : Colors.white30,
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white,
          width: 2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
        return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(
                top: 20,
                left: 20,
                right: 20,
                bottom: 40,
              ),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF1D67C7),
                    Color(0xFFEFBAF5),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(60),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          color: Colors.white,
                        ),
                      ),
                      const Spacer(),
                      const Text(
                        "Unlock Wallet",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(width: 45),
                    ],
                  ),

                  const SizedBox(height: 35),

                  const Icon(
                    Icons.lock_outline,
                    size: 70,
                    color: Colors.white,
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Enter your 4-digit PIN",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      pinDot(0),
                      pinDot(1),
                      pinDot(2),
                      pinDot(3),
                    ],
                  ),

                  const SizedBox(height: 25),

                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.fingerprint,
                      color: Colors.blue.shade700,
                      size: 34,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Expanded(
              child: GridView.count(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                crossAxisCount: 3,
                childAspectRatio: 1.2,
                children: [
                  NumberButton(number: "1", onTap: () => enterPin("1")),
                  NumberButton(number: "2", onTap: () => enterPin("2")),
                  NumberButton(number: "3", onTap: () => enterPin("3")),

                  NumberButton(number: "4", onTap: () => enterPin("4")),
                  NumberButton(number: "5", onTap: () => enterPin("5")),
                  NumberButton(number: "6", onTap: () => enterPin("6")),

                  NumberButton(number: "7", onTap: () => enterPin("7")),
                  NumberButton(number: "8", onTap: () => enterPin("8")),
                  NumberButton(number: "9", onTap: () => enterPin("9")),

                  const SizedBox(),

                  NumberButton(
                    number: "0",
                    onTap: () => enterPin("0"),
                  ),

                  GestureDetector(
                    onTap: deletePin,
                    child: const Center(
                      child: Icon(
                        Icons.backspace_outlined,
                        size: 32,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}