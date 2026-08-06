import 'package:flutter/material.dart';

class CustomShape extends CustomClipper<Path> {

  @override
  Path getClip(Size size) {

    Path path = Path();

    // left side
    path.lineTo(0, size.height - 60);

    // wave 1
    path.quadraticBezierTo(
      size.width * 0.1,
      size.height,
      size.width * 0.30,
      size.height - 40,
    );

    // wave 2
    path.quadraticBezierTo(
      size.width * 0.50,
      size.height - 90,
      size.width * 0.65,
      size.height - 50,
    );

    // wave 3
    path.quadraticBezierTo(
      size.width * 0.63,
      size.height -90,
      size.width * 0.7,
      size.height - 50,
    );

    
    path.lineTo(size.width, 0);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}