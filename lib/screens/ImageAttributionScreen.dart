import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';

class ImageAttributionScreen extends StatelessWidget {
  static const route='/imageattribution';
  const ImageAttributionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HexColor("#191927"),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(

            children: [

              Text(
                  "Image attribution",
                  style: GoogleFonts.inter(

                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: HexColor("#DADADA")

                  ),

              )

            ],

          ),
        ),
      ),


    );
  }
}
