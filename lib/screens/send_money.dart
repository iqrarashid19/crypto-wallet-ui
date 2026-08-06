import "package:flutter/material.dart";
import 'package:crypto_wallet_ui/services/firestore_service.dart';
class SendMoneyScreen extends StatefulWidget {
  const SendMoneyScreen({super.key,required this.phone});
final String phone;
  @override
  State<SendMoneyScreen> createState() => _SendMoneyScreenState();
}

class _SendMoneyScreenState extends State<SendMoneyScreen> {
 final TextEditingController phoneController = TextEditingController();
final TextEditingController amountController = TextEditingController();
final FirestoreService firestoreService = FirestoreService();
Future<void> sendMoney() async {
  if (phoneController.text.trim().isEmpty ||
      amountController.text.trim().isEmpty) {
    return;
  }

  final amount = int.parse(amountController.text.trim());

  final result = await firestoreService.sendMoney(
    senderPhone: widget.phone,
    receiverPhone: phoneController.text.trim(),
    amount: amount,
  );

  if (!mounted) return;

  if (result != "Success") {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(result)),
    );
    return;
  }

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Money Sent Successfully"),
    ),
  );

  phoneController.clear();
  amountController.clear();

  Navigator.pop(context);
}
     @override
       Widget build(BuildContext context) {
         return Scaffold(
           appBar: AppBar(
             title: const Text("Send Money"),
              centerTitle: true,
               ),
               body: Padding(
                padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                     TextField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                        labelText: "Receiver Phone Number",
                        border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                       ),
                     prefixIcon: const Icon(Icons.phone),
                    ),
                   ),
                  const SizedBox(height: 20),
                    TextField(
                     controller: amountController,
                     keyboardType: TextInputType.number,
                     decoration: InputDecoration(
                     labelText: "Amount",
                     border: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(12),
                    ),
                  prefixIcon: const Icon(Icons.currency_rupee),
                 ),
                ),
              const SizedBox(height: 30,),
                SizedBox(
                 width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: ()async {
                     if (phoneController.text.trim().isEmpty ||
                       amountController.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                         const SnackBar(
                           content: Text("Please fill all fields"),
                            ),
                          );
                        return;
                        }
                        await sendMoney();
                      },        
                     child: const Text("Send Money"),
                    ),
                   ),
                 ],
               ),
             ),
           );
         }
       }