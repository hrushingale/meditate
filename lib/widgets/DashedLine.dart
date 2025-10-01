import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

class DashedLinePainter extends CustomPainter {


  double length;
  int cardsLength;
  DashedLinePainter({required this.length,required this.cardsLength});
  @override
  void paint(Canvas canvas, Size size) {

    double dashWidth = 1, dashSpace = 0, startX = size.width / 2, startY = cardsLength*-20;
    final paint = Paint()
      ..color = HexColor("#DADADA")
      ..strokeWidth = 1;

    canvas.drawLine(
        Offset(startX,startY),
        Offset(startX, length-50),


        paint);






  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}