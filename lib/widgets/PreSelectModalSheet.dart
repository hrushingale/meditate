import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/BottomNav.dart';
import 'package:meditation/model/DayCards.dart';

import '../model/Boxes.dart';

class PreSelectModalSheet extends StatefulWidget {

  DayCards musicPlaylist;
  Stream<DateTime> dateStream;
  PreSelectModalSheet({Key? key,required this.musicPlaylist,required this.dateStream}) : super(key: key);

  @override
  _PreSelectModalSheetState createState() => _PreSelectModalSheetState();
}

class _PreSelectModalSheetState extends State<PreSelectModalSheet> {

  TextEditingController time=TextEditingController();
  TextEditingController notes=TextEditingController();
  TimeOfDay selectedTime = TimeOfDay.now();
  DateTime today=DateTime.now();
  Future<void> addToDB() async{


    final addData=DayCards()
      ..dateTime=today
      ..title=widget.musicPlaylist.title
      ..timeOfDay=selectedTime.toString()
      ..hour=selectedTime.hour
      ..minutes=selectedTime.minute
      ..tapped=false
      ..notes=notes.text
      ..image="https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com/o/images%2Fcover.png?alt=media&token=26899eb5-03e5-4b5f-8e65-ef93f7294df5"
      ..time=widget.musicPlaylist.time
      ..url=widget.musicPlaylist.url
      ..startDate=DateTime.now()
      ..endDate=DateTime(2030,12,31)
      ..type="daily"
      ..weekly=[];


    final dayCardsBox=Boxes.getDailyData();
    dayCardsBox.add(addData);

  }



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    widget.dateStream.listen((event) {
      setDate(event);
    });
  }

  void setDate(DateTime value){
    setState(() {

      today=value;
    });


  }



  @override
  Widget build(BuildContext context) {
    return Container(
      color: HexColor("#141414"),
      padding: const EdgeInsets.all(20),

      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              border:Border.all(color: HexColor("#292951"),width: 1),
              borderRadius: BorderRadius.circular(5)

            ),
            child: Row(
              children: [

                ClipRRect(borderRadius: BorderRadius.circular(5),child: Image.network(widget.musicPlaylist.image,width: 60,height: 80,fit: BoxFit.cover,)),
                const SizedBox(width: 20,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: EdgeInsets.only(left: 5),
                      width: MediaQuery.of(context).size.width*0.6,
                      child: Text(
                          widget.musicPlaylist.title,
                        overflow: TextOverflow.ellipsis,

                        style: GoogleFonts.roboto(
                            fontSize: 16,
                            color: Colors.white,
                          ),

                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(Icons.play_arrow,color: HexColor("#D9D9D9"),),
                        Text(
                          "${widget.musicPlaylist.time} mins",
                          style: GoogleFonts.inter(
                              color: HexColor("#DADADA"),
                              fontSize: 12,
                              fontWeight: FontWeight.w600
                          ),
                        )
                      ],

                    ),
                  ],
                ),

              ],
            ),
          ),
          const SizedBox(height: 20,),
          SizedBox(
            width: MediaQuery.of(context).size.width,
            child: TextField(
              controller: time,
              cursorColor: HexColor("#DADADA"),
              style: GoogleFonts.inter(
                  color: HexColor("#DADADA")
              ),
              onTap: ()async{
                selectedTime = (await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                    builder: (context,child){
                      return Theme(
                        data: ThemeData.dark().copyWith(
                          colorScheme: ColorScheme.dark(
                            primary: HexColor("#478FE3"),
                          ),
                          // button colors
                          buttonTheme: ButtonThemeData(
                              colorScheme: ColorScheme.dark()
                          ),
                        ),
                        child: child!,
                      );
                    }
                ))!;
                print(selectedTime);
                setState(() {
                  final localizations = MaterialLocalizations.of(context);
                  final formattedTimeOfDay = localizations.formatTimeOfDay(selectedTime);
                  time.value=TextEditingValue(text: formattedTimeOfDay.toString());
                });

              },
              readOnly: true,


              decoration: InputDecoration(

                hintText: 'Time',


                hintStyle: GoogleFonts.inter(
                  color:HexColor("#DADADA").withOpacity(0.5),
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 20),
                focusColor: HexColor("#DADADA"),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: HexColor("#DADADA"))
                ),
                enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: HexColor("#292951"))
                ),
                prefixIcon: Padding(
                  padding: const EdgeInsets.only(left: 10.0,right: 10),
                  child: SvgPicture.asset("images/meditation_habit/clock.svg",),
                ),
                prefixIconConstraints: BoxConstraints(
                    minHeight: 10,
                    minWidth: 10
                ),



                suffixIcon: time.text.isEmpty?Container(width: 0,):IconButton(icon:Icon(Icons.close,color: HexColor("#DADADA"),),onPressed: (){time.clear();},
                ),
                border: OutlineInputBorder(),

              ),

            ),
          ),
          const SizedBox(height: 20,),
          TextField(
            keyboardType: TextInputType.multiline,
            controller: notes,
            maxLines: 3,
            cursorColor: HexColor("#DADADA"),
            style: GoogleFonts.inter(
                color: HexColor("#DADADA")
            ),
            decoration: InputDecoration(

              hintText: 'Notes',

              hintStyle: GoogleFonts.inter(
                  color: HexColor("#DADADA").withOpacity(0.5),
                  fontSize: 16
              ),
              focusColor: HexColor("#DADADA"),
              focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: HexColor("#DADADA"))
              ),
              enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: HexColor("#292951"))
              ),



              suffixIcon: notes.text.isEmpty?Container(width: 0,):IconButton(icon:Icon(Icons.close,color: HexColor("#DADADA"),),onPressed: (){notes.clear();},
              ),
              border: OutlineInputBorder(),

            ),

          ),
          const SizedBox(height: 20,),
          SizedBox(
            width: MediaQuery.of(context).size.width,
            height: 48,
            child: ElevatedButton(
              onPressed: (){


                addToDB();
                Navigator.pushNamedAndRemoveUntil(context, BottomNav.route, (route) => false);
                Fluttertoast.showToast(
                    msg: "Meditation Added",
                    toastLength: Toast.LENGTH_SHORT,
                    gravity: ToastGravity.BOTTOM,
                    timeInSecForIosWeb: 1,
                    backgroundColor: Colors.black12,
                    textColor: HexColor("#DADADA"),
                    fontSize: 16.0
                );


              },
              child: Text("Save",style: GoogleFonts.inter(fontWeight: FontWeight.w600,fontSize: 18,color: HexColor("#12121E")),),
              style: ElevatedButton.styleFrom(
                  primary: HexColor("#DF8D2E")
              ),
            ),
          )



        ],


      ),



    );
  }
}
