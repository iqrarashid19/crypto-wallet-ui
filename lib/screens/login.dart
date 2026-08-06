 import 'package:flutter/material.dart';
import 'package:crypto_wallet_ui/screens/home.dart';
import 'package:country_code_picker/country_code_picker.dart';
import'package:crypto_wallet_ui/screens/signup.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class LoginScreen extends StatefulWidget {
const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
   final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
 Future<void> loginUser() async {
  try {
    final snapshot = await FirebaseFirestore.instance
        .collection("wallet_users")
        .where("phone", isEqualTo: phoneController.text.trim())
        .where("password", isEqualTo: passwordController.text.trim())
        .get();

    if (!mounted) return;

    if (snapshot.docs.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>  HomeScreen(
          phone: phoneController.text.trim(),
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Invalid Phone Number or Password"),
        ),
      );
    }
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(e.toString()),
      ),
    );
  }
}
 @override
  Widget build(BuildContext context) {
   return Scaffold(
    backgroundColor: Colors.white,
// SafeArea Flutter me is liye use hota hai taake app ka content phone ke notch, 
//status bar, camera cutout aur bottom navigation area ke neeche na chala jaye
     body: SafeArea(
      child: SingleChildScrollView(
        child: Column(
         children: [
           Container(
             width: double.infinity,
              height: 600,
               decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color.fromARGB(255, 29, 103, 199),
                    Color.fromARGB(255, 239, 186, 245),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                   ),
                    borderRadius: BorderRadius.only(
                     bottomLeft: Radius.circular(70),
                     bottomRight: Radius.circular(2),
                    ),
                   ),
                     child: Padding(
                      padding: const EdgeInsets.all(25),
                       child: Column(
 //Column crossAxisAlignment → Left, Center, Right control karta hai.
//Row crossAxisAlignment → Top, Center, Bottom control karta ha                   
                        crossAxisAlignment: CrossAxisAlignment.start,
                         children: [
                          const SizedBox(height: 40),
                           const Text(
                            "Hello,",
                              style: TextStyle(
                               color: Colors.white,
                                fontSize: 32,
                                 fontWeight: FontWeight.bold,
                                ),
                               ),
                                const SizedBox(height: 5),
                                 const Text(
                                  "Please login to your account",
                                    style: TextStyle(
                                     color: Colors.white70,
                                      fontSize: 16,
                                     ),
                                    ),
                                    const SizedBox(height: 30),
                                     TextField(
                                      controller: phoneController,
                                      keyboardType: TextInputType.phone,
                                       decoration: InputDecoration(
       //filled: true ka matlab hota hai ke TextField ke andar background color fill kar do          
                                         filled: true,
                                          fillColor: Colors.white,
                                            hintText: "3246320632",
                                              prefixIcon: CountryCodePicker(
                                               initialSelection: 'PK',
                                                favorite: const ['PK', 'US', 'GB'],
                                                 showCountryOnly: false,
                                                  showOnlyCountryWhenClosed: false,
                                                    alignLeft: false,
                                                   ),
                                                  border: OutlineInputBorder(
                                                   borderRadius: BorderRadius.circular(12),
                                                    borderSide: BorderSide.none,
                                                   ),
                                                 ),
                                               ),
                                                const SizedBox(height: 15),
                                              TextField(
                                                controller: passwordController,
                                               obscureText: true,
                                                decoration: InputDecoration(
                                                 filled: true,
                                                  fillColor: Colors.white,
                                                   hintText: "Password",
                                                    border: OutlineInputBorder(
                                                     borderRadius: BorderRadius.circular(12),
                                                       borderSide: BorderSide.none,
                                                       ),
                                                      ),
                                                     ),
                                                    const SizedBox(height: 10),
 //Align = Widget ki position.
//Alignment = Kahan position deni hai (left, center, right, top, bottom).                                                 
                                                       Align(
                                                        alignment: Alignment.centerRight,
                                                         child: Text(
                                                          "Forgot Password?",
                                                            style: TextStyle(
                                                             color: Colors.white,
                                                              fontWeight: FontWeight.w500,
                                                             ),
                                                           ),
                                                          ),
                                                         const SizedBox(height: 25),
 //SizedBox = Widget ki width aur height fix karne ke liye.
//ElevatedButton ke andar SizedBox = Button ka exact size control karne ke liye.
//Flutter me login screens aur forms me aksar SizedBox(width: double.infinity, height: 50)
// use kiya jata hai taake button full width aur ek jaisi height ka dikhe.                                                        
                                                          SizedBox(
                                                           width: double.infinity,
                                                            height: 50,
                                                             child: ElevatedButton(
                                                              style: ElevatedButton.styleFrom(
                                                               backgroundColor: const Color(0xff5B4DFF),
                                                                shape: RoundedRectangleBorder(
                                                                 borderRadius: BorderRadius.circular(12),
                                                               ),
                                                             ),
                                                            onPressed: () {
                                                            loginUser();
                                                           },
                                                        child: const Text(
                                                         "Sign In",
                                                          style: TextStyle(
                                                           color: Colors.white,
                                                            fontSize: 16,
                                                           ),
                                                         ),
                                                       ),
                                                     ),
                                                   ],
                                                  ),
                                                 ),
                                               ),
                                       const SizedBox(height: 30),
                                        Row(
                                         mainAxisAlignment: MainAxisAlignment.center,
                                           children: [
                                            const Text(
                                             "Don't have an account?",
                                               style: TextStyle(
                                                 fontSize: 16,
                                                  color: Colors.black54,
                                                ),
                                              ),
                                           TextButton(
                                            onPressed: () {
                                             Navigator.push(
                                              context,
                                               MaterialPageRoute(
                                                builder: (context) => const SignupScreen(),
                                              ),
                                            );
                                          },
                                       child: const Text(
                                        "Sign Up",
                                         style: TextStyle(
                                           fontSize: 16,
                                             fontWeight: FontWeight.bold,
                                            ),
                                         ),
                                      ),
                                     ],
                                    ),
                                  const SizedBox(height: 20),
                                   ],
                                 ),
                              ),
                           ),
                       );
                   }
}