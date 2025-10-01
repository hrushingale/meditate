import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/model/DayCards.dart';


class WidgetCard extends StatefulWidget {

  DayCards dayCards;
  WidgetCard({Key? key,required this.dayCards}) : super(key: key);

  @override
  _WidgetCardState createState() => _WidgetCardState();
}

class _WidgetCardState extends State<WidgetCard> {



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {


    });
  }

  @override
  Widget build(BuildContext context) {

    return CachedNetworkImage(
      imageUrl: widget.dayCards.image,
      imageBuilder: (context, imageProvider) {
        return Stack(
            alignment: Alignment.topRight,
            children: [



              Container(
                margin: EdgeInsets.only(top: 10,bottom: 10),
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height*0.14,
                decoration: BoxDecoration(
                    boxShadow: const [
                      BoxShadow(

                        blurRadius: 15,
                      ),
                    ],
                    border: Border.all(
                        color: (widget.dayCards.tapped)?HexColor("#DF8D2E"):HexColor("#292951"),
                        width: 2
                    ),
                    borderRadius: BorderRadius.circular(12),
                    color: HexColor("#191927")
                ),
                child: Row(
                  children: [
                    Container(

                        width: 80,
                        height: MediaQuery.of(context).size.height*0.14,
                        child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image(image: imageProvider,fit: BoxFit.cover,)
                        )
                    ),

                    SizedBox(width: 20,),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [

                          Container(
                            margin: EdgeInsets.only(left: 5),

                            child: Text(
                              widget.dayCards.title,
                              overflow: TextOverflow.ellipsis,

                              style: GoogleFonts.inter(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: HexColor("#DADADA")
                              ),
                            ),
                          ),
                          const SizedBox(height: 10,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const SizedBox(width: 5,),
                              Icon(Icons.play_arrow,color: HexColor("#D9D9D9"),size: 20,),
                              const SizedBox(width: 5,),
                              Text(
                                "${widget.dayCards.time} mins",
                                style: GoogleFonts.inter(
                                    color: HexColor("#DADADA"),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600
                                ),
                              )
                            ],

                          ),
                          const SizedBox(height: 10,),

                          Row(
                            children: [
                              const SizedBox(width: 5,),
                              SvgPicture.asset("images/playerscreen/clock.svg",width: 18,height: 18,),
                              const SizedBox(width: 5,),
                              (
                                  widget.dayCards.timeOfDay=='Before breakfast'||

                                      widget.dayCards.timeOfDay=='Before bedtime'


                              )?Container(
                                width: 110,
                                child: Text(
                                  widget.dayCards.timeOfDay,
                                  style: GoogleFonts.inter(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: HexColor("#DADADA")
                                  ),


                                ),
                              ):Text(


                                MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay(hour: widget.dayCards.hour,minute: widget.dayCards.minutes)),
                                // time,
                                style: GoogleFonts.inter(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: HexColor("#DADADA")
                                ),

                              )
                            ],

                          ),


                        ],
                      ),
                    )

                  ],
                ),


              ),
              widget.dayCards.tapped?Container(
                margin: EdgeInsets.only(top: 10,bottom: 10),
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: HexColor("#DF8D2E"),
                  borderRadius: const BorderRadius.only(topRight: Radius.circular(10),bottomLeft: Radius.circular(10)),
                ),
                child: Icon(Icons.check,color: HexColor("#DADADA"),size: 15,),

              ):Container(),
            ]
        );


      }

      );




  }
}
