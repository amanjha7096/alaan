import 'package:flutter/material.dart';

class MandatoryFieldsBanner extends StatelessWidget {
  const MandatoryFieldsBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: BannerClipper(),
      child: Container(
        height: 20,
        width: 170,
        color: const Color(0xFFF1EFF6),
        alignment: Alignment.center,
        child: const Text(
          'All mandatory fields filled',
          style: TextStyle(
            color: Color(0xFF6E56CF),
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class BannerClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const cut = 12.0;

    return Path()
      ..moveTo(cut, 0)
      ..lineTo(size.width - cut, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}