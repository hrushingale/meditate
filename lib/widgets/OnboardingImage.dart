import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';

class OnboardingImage extends StatelessWidget {

  String url;
  String text1;

  OnboardingImage({Key? key,required this.url,required this.text1}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          color: HexColor("#191927"),
          margin: EdgeInsets.only(top: 50),
          child: Align(alignment:Alignment.topCenter,child: SvgPicture.asset(url),),

        ),

        Padding(
          padding: const EdgeInsets.only(top: 15,bottom: 15),
          child: Text(
            text1,
            style: GoogleFonts.inter(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.white

            ),
            textAlign: TextAlign.center,

          ),
        ),

      ],
    );
  }
}
