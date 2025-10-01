import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:meditation/BottomNav.dart';
import 'package:meditation/main.dart';
import 'package:meditation/screens/PreSelectMeditationScreen.dart';
import 'package:table_calendar/table_calendar.dart';

import '../model/Boxes.dart';
import '../model/DayCards.dart';
import '../widgets/DurationUpdate.dart';
import 'MeditationMoreOptionsScreen.dart';

class MeditationHabitScreen extends StatefulWidget {

  bool editFlag;
  bool oneOff;

  static const route='/meditationhabit';
  final Stream<int> durationStream;

  DayCards dayCards;


  MeditationHabitScreen({Key? key,required this.durationStream,required this.dayCards,required this.editFlag,required this.oneOff}) : super(key: key);

  @override
  _MeditationHabitScreenState createState() => _MeditationHabitScreenState();
}

class _MeditationHabitScreenState extends State<MeditationHabitScreen> {

  TextEditingController habitName=TextEditingController();

  TextEditingController time=TextEditingController();

  TextEditingController notes=TextEditingController();

  TextEditingController duration=TextEditingController();

  TimeOfDay selectedTime = TimeOfDay.now();

  int durationValue=20;

  List cardsList=[];
  DateTime today=DateTime.now();



  Future<void> addToDB() async {

    final box=Boxes.getDailyData();

    print("time of day:"+selectedTime.toString());

    final addData=DayCards()
      ..dateTime=DateTime.now()
      ..title=habitName.text
      ..timeOfDay=selectedTime.toString()
      ..hour=selectedTime.hour
      ..minutes=selectedTime.minute
      ..tapped=false
      ..notes=notes.text
      ..image="https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com/o/images%2Fcover.png?alt=media&token=26899eb5-03e5-4b5f-8e65-ef93f7294df5"
      ..time=durationValue
      ..url=""
      ..startDate=DateTime.now()
      ..endDate=DateTime(2030,12,31)
      ..type="daily"
      ..weekly=[];


    box.add(addData);

  }

  Future<void> updateDB() async {


    final box=Boxes.getDailyData();

    print("time of day:"+selectedTime.toString());

    widget.dayCards.dateTime=DateTime.now();
    widget.dayCards.title=habitName.text;
    widget.dayCards.timeOfDay=selectedTime.toString();
    widget.dayCards.hour=selectedTime.hour;
    widget.dayCards.minutes=selectedTime.minute;
    widget.dayCards.tapped=false;
    widget.dayCards.notes=notes.text;
    widget.dayCards.image="https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com/o/images%2Fcover.png?alt=media&token=26899eb5-03e5-4b5f-8e65-ef93f7294df5";
    widget.dayCards.time=durationValue;
    widget.dayCards.url="";
    widget.dayCards.save();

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
    widget.durationStream.listen((event) {

        setDuration(event);

    });


    setState(() {

      habitName.text=widget.dayCards.title;
      duration.text=widget.dayCards.time.toString()+" mins";
      durationValue=widget.dayCards.time;
      notes.text=widget.dayCards.notes;
      selectedTime=TimeOfDay.now();


    });
  }

  void setDuration(int value)async{
    setState(() {
    durationValue=value;
    });
  }



  @override
  Widget build(BuildContext context) {
    final localizations = MaterialLocalizations.of(context);
    final formattedTimeOfDay = localizations.formatTimeOfDay(selectedTime);
    time.value=TextEditingValue(text: formattedTimeOfDay.toString());
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20)),

        color: HexColor("#141414"),
      ),
      child: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(

            mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                IconButton(
                  icon:Icon(Icons.chevron_left),
                  color: HexColor("#DADADA"),
                  onPressed: (){
                    Navigator.pop(context);
                  },
                  autofocus: true,
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.all(0),
                  constraints: BoxConstraints(),

                ),
                SizedBox(width: 10,),

                Text(
                    (widget.oneOff)?"One off meditation":"Meditation habit",

                  style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: HexColor("#DADADA")


                  ),


                )
              ],





            ),
            SizedBox(height: 20,),
            TextField(
              controller: habitName,
              cursorColor: HexColor("#DADADA"),
              style: GoogleFonts.inter(
                  color: HexColor("#DADADA")
              ),



              decoration: InputDecoration(

                  hintText: (widget.oneOff)?'Name':'Meditation habit',
                  labelStyle: GoogleFonts.inter(
                    color: HexColor("#DADADA"),
                  ),
                  hintStyle: GoogleFonts.roboto(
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
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(left: 10.0,right: 10),
                    child: SvgPicture.asset("images/meditation_habit/clipboard.svg",),
                  ),
                  prefixIconConstraints: const BoxConstraints(
                      minHeight: 10,
                      minWidth: 10
                  ),


                  suffixIcon: habitName.text.isEmpty?Container(width: 0,):IconButton(icon:Icon(Icons.close,color: HexColor("#DADADA"),),onPressed: (){habitName.clear();},
                  ),
                  border: OutlineInputBorder()
              ),
            ),
            SizedBox(height: 10,),

            Row(

              children: [
                Expanded(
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
                SizedBox(width:10,),
                Container(
                  width: MediaQuery.of(context).size.width*0.4,
                  child: TextField(
                    controller: duration,
                    cursorColor: HexColor("#DADADA"),
                    style: GoogleFonts.inter(
                        color: HexColor("#DADADA")
                    ),
                    onTap: (){
                      showDialog(context: context, builder: (BuildContext context)=>DurationUpdate(duration: durationValue,));
                      setState(() {
                        widget.durationStream.listen((event) {
                          duration.value=TextEditingValue(text: event.toString()+" mins");
                          durationValue=event;
                        }
                        );

                      });

                    },
                    readOnly: true,
                    decoration: InputDecoration(

                      hintText: 'Duration',
                      hintStyle: GoogleFonts.inter(
                          color:HexColor("#DADADA").withOpacity(0.5),
                          fontSize: 16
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
                        child: SvgPicture.asset("images/meditation_habit/timer.svg",),
                      ),
                      prefixIconConstraints: BoxConstraints(
                          minHeight: 10,
                          minWidth: 10
                      ),



                      suffixIcon: duration.text.isEmpty?Container(width: 0,):IconButton(icon:Icon(Icons.close,color: HexColor("#DADADA"),),onPressed: (){duration.clear();},
                      ),
                      border: OutlineInputBorder(),

                    ),

                  ),
                ),
              ],
            ),
            SizedBox(height: 10,),

            Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: TextField(
                keyboardType: TextInputType.multiline,
                controller: notes,
                maxLines: 5,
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
            ),
            SizedBox(height: 20,),
            Container(
              width: MediaQuery.of(context).size.width,
              height: 48,
              child: (widget.oneOff)?ElevatedButton(
                onPressed: (){



                    setState(() {
                      addToDB();
                    });
                  Navigator.pop(context);
                  Navigator.pop(context);
                    dateController.add(DateTime.now());





                },
                child: Text("Save",style: GoogleFonts.inter(fontWeight: FontWeight.w600,fontSize: 18,color: HexColor("#12121E")),),
                style: ElevatedButton.styleFrom(
                    primary: HexColor("#DF8D2E")
                ),
              ):ElevatedButton(
                onPressed: (){

                  if(widget.editFlag){
                    setState(() {
                      updateDB();
                    });
                    Navigator.pop(context);

                  }
                  else{
                    setState(() {
                      addToDB();
                    });
                    Navigator.pop(context);

                    showModalBottomSheet<dynamic>(
                        backgroundColor: Colors.transparent,


                        isScrollControlled: true,

                        context: context,
                        builder: (context)=>Wrap(
                          children: [
                            MeditationMoreOptionsScreen(
                              planStream: planController.stream,


                              dayCards: widget.dayCards,
                            weeklyStream: weeklyListController.stream, endDateStream: endDateController.stream, title: habitName.text, occurrenceStream: occurrenceController.stream,
                            endsStream: endsController.stream,
                          )
                          ],
                        )

                    );

                    // Navigator.push(context,MaterialPageRoute(
                    //     builder: (context)=>MeditationMoreOptionsScreen(planStream: planController.stream,dayCards: widget.dayCards,
                    //       weeklyStream: weeklyListController.stream, endDateStream: endDateController.stream, title: habitName.text, occurrenceStream: occurrenceController.stream,
                    //       endsStream: endsController.stream,
                    //     )));
                  }


                  dateController.add(DateTime.now());



                },
                child: Text(widget.editFlag?"Update":"Continue",style: GoogleFonts.inter(fontWeight: FontWeight.w600,fontSize: 18,color: HexColor("#12121E")),),
                style: ElevatedButton.styleFrom(
                    primary: HexColor("#DF8D2E")
                ),
              )
            )


          ],


        ),
      ),



    );
  }
}
