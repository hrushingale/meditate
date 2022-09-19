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
  List<String> weeklyList=[];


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
    daycard.startDate=DateTime.now();
    if(selected==0){
      endDate=DateTime(2032,12,31);
    }
    else if(selected==1){
      endDate=widget.dayCards.dateTime.add(Duration(days: occurrences));
      DateTime dateTime=DateTime.now().add(Duration(days: 1));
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
          ..startDate=DateTime.now()
          ..endDate=endDate
          ..type=planType
          ..weekly=weeklyList;


        box.add(addData);


        dateTime=dateTime.add(Duration(days: 1));
      }

    }
    else if(selected==2){
      DateTime dateTime=DateTime.now().add(Duration(days: 1));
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
          ..startDate=DateTime.now()
          ..endDate=endDate
          ..type=planType
          ..weekly=weeklyList;


        box.add(addData);


        dateTime=dateTime.add(Duration(days: 1));
      }
    }
    daycard.endDate=endDate;
    daycard.weekly=weeklyList;
    daycard.save();

  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: HexColor("#191927"),
        resizeToAvoidBottomInset: false,


        body: Padding(
          padding: const EdgeInsets.all(25.0),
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

              SizedBox(height: MediaQuery.of(context).size.height*0.05,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Start date",
                    style: GoogleFonts.inter(

                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: HexColor("#DADADA")
                  ),),
                  Text(

                    "Today",
                    style: GoogleFonts.inter(

                        fontSize: 14,
                        color: HexColor("#DF8D2E"),
                      decoration: TextDecoration.underline


                    ),),


                ],
              ),

              SizedBox(height: MediaQuery.of(context).size.height*0.05,),
              Text(
                "Repeats",
                style: GoogleFonts.inter(

                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: HexColor("#DADADA")


                ),),
              RepeatsWidget(planStream: planController.stream),

              SizedBox(height: MediaQuery.of(context).size.height*0.05,),
             DaySelection(),

              SizedBox(height: MediaQuery.of(context).size.height*0.05,),
              Text(
                "Ends",
                style: GoogleFonts.inter(

                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: HexColor("#DADADA")


                ),),
              MeditationFrequency(occurrences: occurrenceController.stream),
              const Spacer(),

              SizedBox(
                width: MediaQuery.of(context).size.width,
                height: 48,
                child: ElevatedButton(
                  onPressed: (){
                    saveToDB();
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
                  style: ElevatedButton.styleFrom(
                      primary: HexColor("#DF8D2E")
                  ),
                  child: Text("Add meditation",style: GoogleFonts.inter(fontWeight: FontWeight.w600,fontSize: 18,color: HexColor("#12121E")),),
                ),
              )

            ],

          ),
        ),


      ),
    );
  }
}
