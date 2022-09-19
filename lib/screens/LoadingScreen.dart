import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';

class LoadingScreen extends StatefulWidget {



  const LoadingScreen({Key? key}) : super(key: key);

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> with SingleTickerProviderStateMixin {
  late AnimationController animationController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    animationController=AnimationController(vsync: this,duration: Duration(milliseconds: 250));
    animationController.forward();

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HexColor("#191927"),


      body: SlideTransition(
        position: Tween(
            begin: const Offset(0, 1),
            end: const Offset(0, 0.0),
        )
            .animate(animationController),
        child: Center(
          child: Column(

            children: [
              SvgPicture.asset("images/app_icon.svg"),
              CircularProgressIndicator(),
              SizedBox(height: 20,),
              Text(
                "Loading...",
              style: GoogleFonts.inter(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Colors.white
              ),

              )



            ],


          ),
        ),
      ),


    );
  }
}
