import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:numberpicker/numberpicker.dart';

import '../main.dart';



class DurationUpdate extends StatefulWidget {
  int duration;
  DurationUpdate({Key? key,required this.duration}) : super(key: key);

  @override
  _DurationUpdateState createState() => _DurationUpdateState();
}

class _DurationUpdateState extends State<DurationUpdate> {
  int duration=60;


  @override
  void initState() {
    duration=widget.duration;
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
        alignment: Alignment.center,
        children:[
          Container(
            width: MediaQuery.of(context).size.width*0.65,
            height: MediaQuery.of(context).size.height*0.3,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: HexColor("#272A2F"),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    NumberPicker(

                      value: duration,
                      textStyle: GoogleFonts.inter(
                          fontSize: 15,color: HexColor("#DADADA"),fontWeight: FontWeight.w600,
                          textStyle: const TextStyle(
                              decoration: TextDecoration.none
                          )
                      ),
                      selectedTextStyle:GoogleFonts.inter(
                          fontSize: 20,color: HexColor("#DF8D2E"),fontWeight: FontWeight.bold,
                          textStyle: const TextStyle(
                              decoration: TextDecoration.none
                          )
                      ) ,
                      zeroPad: true,
                      itemCount: 3,
                      minValue: 0,
                      maxValue: 60,
                      step: 1,

                      haptics: true,
                      onChanged: (value) {
                        setState(() {
                          duration = value;

                        });

                        durationController.add(value);
                      },
                    ),
                    Text(" Mins",style: GoogleFonts.inter(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: HexColor("#DF8D2E")
                      
                    ),)
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(onPressed: (){Navigator.pop(context);}, child: Text("Cancel",style: GoogleFonts.inter(fontSize: 14,fontWeight: FontWeight.w600,color: HexColor("#DADADA")),)),
                    TextButton(onPressed: (){
                      Navigator.pop(context);
                    }, child: Text("OK",style: GoogleFonts.inter(fontSize: 14,fontWeight: FontWeight.w600,color: HexColor("#DF8D2E")),)),

                  ],
                )

              ],
            ),


          ),
        ]
    );
  }
  String durationMapper(String text){
    return text+" mins";
  }
}