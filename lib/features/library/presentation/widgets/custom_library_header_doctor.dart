import 'package:flutter/material.dart';

class CustomLibraryHeaderD extends StatelessWidget {
  final double height;
  final String bookImageAsset;

  const CustomLibraryHeaderD({
    Key? key,
    this.height = 170,
    required this.bookImageAsset,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        ClipPath(
          clipper: _CurvedHeaderClipper(),
          child: Container(
            height: height,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF223A5E),
                  Color(0xFF223A5E),
                  Color(0xFF223A5E),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: height * 0.35,
          child: Image.asset(bookImageAsset, height: 70, fit: BoxFit.contain),
        ),
      ],
    );
  }
}

class _CurvedHeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 40);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 40,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
