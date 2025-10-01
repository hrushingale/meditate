
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/model/DayCards.dart';
import 'package:meditation/screens/MeditationHabitScreen.dart';
import 'package:meditation/screens/PreSelectMeditationScreen.dart';

import '../main.dart';

class MeditationSelection extends StatefulWidget {

  String type;

  MeditationSelection({Key? key,required this.type}) : super(key: key);

  @override
  _MeditationSelectionState createState() => _MeditationSelectionState();
}

class _MeditationSelectionState extends State<MeditationSelection> {



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("tapped");
  }

  DayCards dayCards=DayCards()
    ..timeOfDay=""
    ..time=0
    ..minutes=0
    ..hour=0
    ..title=""
    ..dateTime=DateTime.now()
    ..image=""
    ..url=""
    ..notes=""
    ..tapped=false
    ..startDate=DateTime.now()
    ..endDate=DateTime(2030,12,31)
    ..type="daily"
    ..weekly=[];


  @override
  Widget build(BuildContext context) {

    return Container(
      height: 200,
      width: MediaQuery.of(context).size.height,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20)),

        color: HexColor("#141414"),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.only(left: 20,right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
              (widget.type=="one-off")?"One off meditation":"Meditation habit",
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: HexColor("#DADADA")
                ),
                ),
                IconButton(icon:Icon(Icons.close,color: HexColor("#DADADA")),onPressed: (){Navigator.pop(context);},padding: EdgeInsets.all(0),constraints: BoxConstraints(),)
              ],
            ),
          ),
          SizedBox(height: 20,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,

            children: [
              GestureDetector(
                onTap: (){
                  showModalBottomSheet<dynamic>(
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,

                      context: context,
                      builder: (context) {


                        print("tapped");
                        return Wrap(
                            children: [
                          MeditationHabitScreen(
                            durationStream: durationController.stream,
                            dayCards: dayCards,
                            editFlag: false,
                            oneOff: (widget.type=="one-off")?true:false,
                          )
                        ]
                        );
                      });

                },
                child: Column(
                  children: [
                    SvgPicture.asset("images/offmeditation/add_new.svg",width: 70,height: 70,),
                    SizedBox(height: 7,),
                    Text(
                      "Add new",
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: HexColor("#DADADA")
                    ),
                    )
                  ],
                ),
              ),
              GestureDetector(
                onTap: (){

                  Navigator.push(context, MaterialPageRoute(builder: (context)=>PreSelectMeditationScreen(type: widget.type,)));

                  // Navigator.pushNamed(context, PreSelectMeditationScreen.route);

                },
                child: Column(
                  children: [
                    SvgPicture.asset("images/offmeditation/pre_select.svg",width: 70,height: 70,),
                    SizedBox(height: 7,),

                    Text(
                      "Pre select meditation",
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: HexColor("#DADADA")
                      ),
                    )
                  ],
                ),
              )
            ],
          )

        ],

      ),
    );
  }
}
