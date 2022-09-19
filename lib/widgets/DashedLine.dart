import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

class DashedLinePainter extends CustomPainter {
  bool state;
  int index;
  int length;
  double height;
  DashedLinePainter({required this.state,required this.index,required this.length,required this.height});
  @override
  void paint(Canvas canvas, Size size) {

      double dashWidth = 15, dashSpace = 14, startX = size.width / 2, startY = (index==0)?70:(index==length-1)?-55:15;
      final paint = Paint()
        ..color = HexColor("#DADADA")
        ..strokeWidth = 1;
      while (startY < size.height) {
        canvas.drawLine(
            Offset(startX, startY), Offset(startX, startY + dashWidth), paint
        );
        startY += dashWidth + dashSpace;
      }





  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}