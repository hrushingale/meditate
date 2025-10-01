import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/BottomNav.dart';
import 'package:meditation/model/DayCards.dart';
import 'package:table_calendar/table_calendar.dart';

import '../main.dart';
import '../model/Boxes.dart';
import '../screens/MeditationMoreOptionsScreen.dart';

class PreSelectModalSheet extends StatefulWidget {

  DayCards musicPlaylist;
  Stream<DateTime> dateStream;
  String type;
  PreSelectModalSheet({Key? key,required this.musicPlaylist,required this.dateStream,required this.type}) : super(key: key);

  @override
  _PreSelectModalSheetState createState() => _PreSelectModalSheetState();
}

class _PreSelectModalSheetState extends State<PreSelectModalSheet> {

  TextEditingController time=TextEditingController();
  TextEditingController notes=TextEditingController();
  TimeOfDay selectedTime = TimeOfDay.now();
  DateTime today=DateTime.now();
  Future<void> addToDB() async{




  }
  TimeOfDay? todaySleep,todayWakeUp;

  void getTime(){
    final box=Boxes.getSleepSchedule();
    final element=box.values.singleWhere((element) => isSameDay(element.dateTime, DateTime.now()));
    todaySleep=TimeOfDay(hour: element.sleepHour, minute: element.sleepMin);
    todayWakeUp=TimeOfDay(hour: element.wakeUpHour, minute: element.wakeUpMin);
    print("today sleep:"+todaySleep.toString());
    print("today sleep:"+todayWakeUp.toString());

  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getTime();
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
                TimeOfDay? newTime = (
                    await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),

                    )

                );

                if(newTime!=null){
                  DateTime today=DateTime.now();
                  DateTime wakeUp=DateTime(today.year,today.month,today.day,todayWakeUp!.hour,todayWakeUp!.minute);
                  DateTime sleep=DateTime(today.year,today.month,today.day,todaySleep!.hour,todaySleep!.minute);
                  DateTime newTimeDate=DateTime(today.year,today.month,today.day,newTime!.hour,newTime!.minute);
                  if(newTimeDate.isBefore(sleep)&&newTimeDate.isAfter(wakeUp)){

                    selectedTime=newTime;

                    print(selectedTime);
                  }
                  else{
                    Fluttertoast.showToast(
                        msg: "Time has to be between sleep and wakeup time!",
                        toastLength: Toast.LENGTH_LONG,
                        gravity: ToastGravity.BOTTOM,
                        timeInSecForIosWeb: 1,
                        backgroundColor: Colors.black12,
                        textColor: HexColor("#DADADA"),
                        fontSize: 16.0
                    );
                  }

                }
                else{
                  print("null Time");
                }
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



                if(widget.type=="one-off"){
                  final dayCardsBox=Boxes.getDailyData();
                  dayCardsBox.add(addData);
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
                }
                else{
                  final dayCardsBox=Boxes.getDailyData();
                  dayCardsBox.add(addData);

                  Navigator.pushNamedAndRemoveUntil(context, BottomNav.route, (route) => false);

                  showModalBottomSheet<dynamic>(
                      backgroundColor: Colors.transparent,


                      isScrollControlled: true,

                      context: context,
                      builder: (context)=>Wrap(
                        children: [
                          MeditationMoreOptionsScreen(
                            planStream: planController.stream,


                            dayCards: addData,
                            weeklyStream: weeklyListController.stream, endDateStream: endDateController.stream, title: addData.title, occurrenceStream: occurrenceController.stream,
                            endsStream: endsController.stream,
                          )
                        ],
                      )

                  );


                }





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
