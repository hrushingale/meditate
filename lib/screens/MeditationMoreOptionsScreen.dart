import 'dart:async';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/main.dart';
import 'package:meditation/model/DayCards.dart';
import 'package:meditation/widgets/day_selection.dart';
import 'package:meditation/widgets/repeats_widget.dart';

import '../BottomNav.dart';
import '../model/Boxes.dart';
import '../widgets/meditation_frequency.dart';
import 'package:intl/intl.dart';



class MeditationMoreOptionsScreen extends StatefulWidget {
  DayCards dayCards;
  Stream<int> planStream;
  String title;
  Stream<DateTime> endDateStream;
  Stream<List<String>> weeklyStream;
  Stream<int> occurrenceStream;
  Stream<int> endsStream;
  static const route='/meditationmoreoptions';
  MeditationMoreOptionsScreen({Key? key,

    required this.title,
    required this.planStream,required this.dayCards,
    required this.endDateStream,required this.weeklyStream,
    required this.occurrenceStream,
    required this.endsStream

  }) : super(key: key);

  @override
  _MeditationMoreOptionsScreenState createState() => _MeditationMoreOptionsScreenState();
}

class _MeditationMoreOptionsScreenState extends State<MeditationMoreOptionsScreen> {
  int occurrences=0;
  int plan=0;
  int selected=0;
  String planType="daily";
  DateTime endDate=DateTime(2030,12,31);
  DateTime startDate=DateTime.now();
  List<String> weeklyList=[];


  DateFormat dateFormat=DateFormat("dd MMM yyyy");
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    widget.planStream.listen((event) {
      setPlan(event);
    });

    widget.endDateStream.listen((event) {
      setEndDate(event);
    });

    widget.weeklyStream.listen((event) {
      setWeeklyList(event);
    });


    widget.occurrenceStream.listen((event) {
      setOccur(event);
    });

    widget.endsStream.listen((event) {
      setEnds(event);

    });

  }

  void setEnds(int value){
    setState(() {

      selected=value;
    });
    print("main ends selected"+selected.toString());

  }

  void setOccur(int value){
    setState(() {
      occurrences=value;
    });
    print("main occurrences:"+occurrences.toString());
  }


  void setPlan(int value){
    setState(() {
      plan=value;
      if(value==1){
        planType="weekly";
      }
      if(value==2){
        planType="monthly";
      }
    });

    print("Plan"+plan.toString());
  }

  void setEndDate(DateTime value){
    setState(() {
      endDate=value;
    });
    print("COntroller trigerred:"+endDate.toString());
  }

  void setWeeklyList(List<String> value){
    setState(() {
      weeklyList=value;
    });
    print("COntroller trigerred:"+weeklyList.toString());
  }

  void saveToDB() async{

    final box=Boxes.getDailyData();

    DayCards daycard=box.values.firstWhere((element) => element.title==widget.title);
    daycard.type=planType;
    daycard.startDate=startDate;
    daycard.dateTime=startDate;

    if(planType=="monthly"){

      if(selected==0){
        endDate=DateTime(startDate.year+2,startDate.month,startDate.day);
        DateTime dateTime=DateTime(startDate.year,startDate.month+1,startDate.day);
        while(DateTime(dateTime.year,dateTime.month)!=DateTime(endDate.year,endDate.month)){
          print("widget title"+widget.dayCards.title);
          final box=Boxes.getDailyData();
          final addData=DayCards()
            ..dateTime=dateTime
            ..title=daycard.title
            ..timeOfDay=daycard.timeOfDay
            ..hour=daycard.hour
            ..minutes=daycard.minutes
            ..tapped=false
            ..notes=daycard.notes
            ..image="https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com/o/images%2Fcover.png?alt=media&token=26899eb5-03e5-4b5f-8e65-ef93f7294df5"
            ..time=daycard.time
            ..url=""
            ..startDate=startDate
            ..endDate=endDate
            ..type=planType
            ..weekly=weeklyList;

          box.add(addData);


          dateTime=DateTime(dateTime.year,dateTime.month+1,dateTime.day);
        }
      }
      if(selected==1){
        endDate=DateTime(startDate.year,startDate.month+occurrences,startDate.day);
        DateTime dateTime=DateTime(startDate.year,startDate.month+1,startDate.day);
        while(DateTime(dateTime.year,dateTime.month)!=DateTime(endDate.year,endDate.month)){
          print("widget title"+widget.dayCards.title);
          final box=Boxes.getDailyData();
          final addData=DayCards()
            ..dateTime=dateTime
            ..title=daycard.title
            ..timeOfDay=daycard.timeOfDay
            ..hour=daycard.hour
            ..minutes=daycard.minutes
            ..tapped=false
            ..notes=daycard.notes
            ..image="https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com/o/images%2Fcover.png?alt=media&token=26899eb5-03e5-4b5f-8e65-ef93f7294df5"
            ..time=daycard.time
            ..url=""
            ..startDate=startDate
            ..endDate=endDate
            ..type=planType
            ..weekly=weeklyList;

          box.add(addData);


          dateTime=DateTime(dateTime.year,dateTime.month+1,dateTime.day);
        }
      }

      if(selected==2){
        DateTime dateTime=startDate;
        while(dateTime.isBefore(endDate)){
          print("widget title"+widget.dayCards.title);
          final box=Boxes.getDailyData();
          final addData=DayCards()
            ..dateTime=dateTime
            ..title=daycard.title
            ..timeOfDay=daycard.timeOfDay
            ..hour=daycard.hour
            ..minutes=daycard.minutes
            ..tapped=false
            ..notes=daycard.notes
            ..image="https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com/o/images%2Fcover.png?alt=media&token=26899eb5-03e5-4b5f-8e65-ef93f7294df5"
            ..time=daycard.time
            ..url=""
            ..startDate=startDate
            ..endDate=endDate
            ..type=planType
            ..weekly=weeklyList;

          box.add(addData);


          dateTime=DateTime(dateTime.year,dateTime.month+1,dateTime.day);
        }
      }
    }
    else{
      if(selected==0&&planType!="weekly"){

        endDate=DateTime.now().add(Duration(days: 30));
        DateTime dateTime=startDate.add(Duration(days: 1));
        while(DateTime(dateTime.year,dateTime.month,dateTime.day)!=DateTime(endDate.year,endDate.month,endDate.day)){
          print("widget title"+widget.dayCards.title);
          final box=Boxes.getDailyData();
          final addData=DayCards()
            ..dateTime=dateTime
            ..title=daycard.title
            ..timeOfDay=daycard.timeOfDay
            ..hour=daycard.hour
            ..minutes=daycard.minutes
            ..tapped=false
            ..notes=daycard.notes
            ..image="https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com/o/images%2Fcover.png?alt=media&token=26899eb5-03e5-4b5f-8e65-ef93f7294df5"
            ..time=daycard.time
            ..url=""
            ..startDate=startDate
            ..endDate=endDate
            ..type=planType
            ..weekly=weeklyList;


          box.add(addData);


          dateTime=dateTime.add(Duration(days: 1));
        }
      }
      else if(selected==1&&planType!="weekly"){
        endDate=widget.dayCards.dateTime.add(Duration(days: occurrences));
        DateTime dateTime=startDate.add(Duration(days: 1));
        while(DateTime(dateTime.year,dateTime.month,dateTime.day)!=DateTime(endDate.year,endDate.month,endDate.day)){
          print("widget title"+widget.dayCards.title);
          final box=Boxes.getDailyData();
          final addData=DayCards()
            ..dateTime=dateTime
            ..title=daycard.title
            ..timeOfDay=daycard.timeOfDay
            ..hour=daycard.hour
            ..minutes=daycard.minutes
            ..tapped=false
            ..notes=daycard.notes
            ..image="https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com/o/images%2Fcover.png?alt=media&token=26899eb5-03e5-4b5f-8e65-ef93f7294df5"
            ..time=daycard.time
            ..url=""
            ..startDate=startDate
            ..endDate=endDate
            ..type=planType
            ..weekly=weeklyList;


          box.add(addData);


          dateTime=dateTime.add(Duration(days: 1));
        }

      }
      else if(selected==1&&planType=="weekly"){
        endDate=widget.dayCards.dateTime.add(Duration(days: occurrences*7));
        // DateTime dateTime=startDate.add(Duration(days: 1));
        // while(DateTime(dateTime.year,dateTime.month,dateTime.day)!=DateTime(endDate.year,endDate.month,endDate.day)){
        //   print("widget title"+widget.dayCards.title);
        //   final box=Boxes.getDailyData();
        //   final addData=DayCards()
        //     ..dateTime=dateTime
        //     ..title=daycard.title
        //     ..timeOfDay=daycard.timeOfDay
        //     ..hour=daycard.hour
        //     ..minutes=daycard.minutes
        //     ..tapped=false
        //     ..notes=daycard.notes
        //     ..image="https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com/o/images%2Fcover.png?alt=media&token=26899eb5-03e5-4b5f-8e65-ef93f7294df5"
        //     ..time=daycard.time
        //     ..url=""
        //     ..startDate=startDate
        //     ..endDate=endDate
        //     ..type=planType
        //     ..weekly=weeklyList;
        //
        //
        //   box.add(addData);
        //
        //
        //   dateTime=dateTime.add(Duration(days: 1));
        // }

      }
      else if(selected==2&&planType!="weekly"){
        DateTime dateTime=startDate.add(Duration(days: 1));
        while(DateTime(dateTime.year,dateTime.month,dateTime.day)!=DateTime(endDate.year,endDate.month,endDate.day)){
          print("widget title"+widget.dayCards.title);
          final box=Boxes.getDailyData();
          final addData=DayCards()
            ..dateTime=dateTime
            ..title=daycard.title
            ..timeOfDay=daycard.timeOfDay
            ..hour=daycard.hour
            ..minutes=daycard.minutes
            ..tapped=false
            ..notes=daycard.notes
            ..image="https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com/o/images%2Fcover.png?alt=media&token=26899eb5-03e5-4b5f-8e65-ef93f7294df5"
            ..time=daycard.time
            ..url=""
            ..startDate=startDate
            ..endDate=endDate
            ..type=planType
            ..weekly=weeklyList;


          box.add(addData);


          dateTime=dateTime.add(Duration(days: 1));
        }
      }
      // else if(selected==2&&planType=="weekly"){
      //
      // }
    }





    daycard.endDate=endDate;
    daycard.weekly=weeklyList;
    daycard.save();

  }

  void setStartDate()async{
    final DateTime? selected = await showDatePicker(
      context: context,
      builder: (context, child) {
        return Theme(
          data: ThemeData().copyWith(
            colorScheme: ColorScheme.light(
              primary: HexColor("#D16835"),
              onPrimary: HexColor("#474747"),
              surface: HexColor("#D16835"),
              onSurface: Colors.white,



            ),







            dialogBackgroundColor: HexColor("#222222"),




          ),
          child: child!,
        );
      },
      initialDate: startDate,
      firstDate: startDate,
      lastDate: DateTime(2032),

    );
    if (selected != null ) {
      setState(() {
        startDate = selected;
      });
      print("start date:"+startDate.toString());

    }
    else{
      startDate=DateTime.now();
    }
  }



  @override
  Widget build(BuildContext context) {
    return Container(


      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: HexColor("#141414")


      ),


      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                  "Meditation habit",

                  style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: HexColor("#DADADA")
                  ),
                )
              ],
            ),

            SizedBox(height: 20,),
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: HexColor("#222222"),
                borderRadius: BorderRadius.circular(20)
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.calendar_month,color: HexColor("#DF8D2E"),),
                      SizedBox(width: 10,),
                      Text(
                        "Start date",
                        style: GoogleFonts.inter(

                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: HexColor("#DADADA")
                        ),),
                    ],
                  ),

                  GestureDetector(
                    onTap: (){
                      setStartDate();
                    },
                    child: Text(

                      dateFormat.format(startDate),
                      style: GoogleFonts.inter(

                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: HexColor("#DF8D2E"),


                      ),),
                  ),


                ],
              ),
            ),

            SizedBox(height: 20,),
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                  color: HexColor("#222222"),
                  borderRadius: BorderRadius.circular(20)
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Repeats",
                    style: GoogleFonts.inter(

                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: HexColor("#DADADA")


                    ),),
                  RepeatsWidget(planStream: planController.stream),
                  SizedBox(height: 20,),
                  (plan==1)?DaySelection():Container(),
                ],
              ),
            ),




            SizedBox(height: 20,),
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                  color: HexColor("#222222"),
                  borderRadius: BorderRadius.circular(20)
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Ends",
                    style: GoogleFonts.inter(

                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: HexColor("#DADADA")


                    ),),

                  MeditationFrequency(occurrences: occurrenceController.stream),
                ],
              ),

            ),

            SizedBox(height: 20,),

            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: 48,
              child: ElevatedButton(
                onPressed: (){
                  saveToDB();
                  // Navigator.pushNamedAndRemoveUntil(context, BottomNav.route, (route) => false);
                  Navigator.pop(context);

                  Fluttertoast.showToast(
                      msg: "Meditation Added",
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.BOTTOM,
                      timeInSecForIosWeb: 1,
                      backgroundColor: Colors.black12,
                      textColor: HexColor("#DADADA"),
                      fontSize: 16.0
                  );
                  dateController.add(DateTime.now());


                },
                style: ElevatedButton.styleFrom(
                    primary: HexColor("#DF8D2E")
                ),
                child: Text("Add meditation",style: GoogleFonts.inter(fontWeight: FontWeight.w600,fontSize: 18,color: HexColor("#12121E")),),
              ),
            )

          ],

        ),
      ),


    );
  }
}
