import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/main.dart';

import '../model/WeeklyPlan.dart';

class DaySelection extends StatefulWidget {
  DaySelection({Key? key}) : super(key: key);

  @override
  _DaySelectionState createState() => _DaySelectionState();
}

class _DaySelectionState extends State<DaySelection> {
  int count=0;
  int fastingDays=7;

  List<String> selectedDays=[];

  List<WeeklyPlan> weekList=[
    WeeklyPlan(day: "M",actualDay: "Monday", tapped: false),
    WeeklyPlan(day: "T",actualDay: "Tuesday", tapped: false),
    WeeklyPlan(day: "W",actualDay: "Wednesday", tapped: false),
    WeeklyPlan(day: "T",actualDay: "Thursday", tapped: false),
    WeeklyPlan(day: "F",actualDay: "Friday", tapped: false),
    WeeklyPlan(day: "S",actualDay: "Saturday", tapped: false),
    WeeklyPlan(day: "S",actualDay: "Sunday", tapped: false),
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

  }

  addToList(){
    selectedDays.clear();
    for (var element in weekList) {
      if(element.tapped){
        selectedDays.add(element.actualDay);
      }
    }
    print(selectedDays);
    weeklyListController.add(selectedDays);
  }



  @override
  Widget build(BuildContext context) {
    return SizedBox(

        height: 40,
        width: MediaQuery.of(context).size.width,
        child:Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          children: [
            buildWeek(context, weekList[0]),
            buildWeek(context, weekList[1]),
            buildWeek(context, weekList[2]),
            buildWeek(context, weekList[3]),
            buildWeek(context, weekList[4]),
            buildWeek(context, weekList[5]),
            buildWeek(context, weekList[6]),
          ],
        )

    );
  }
  void uncheckAll(){
    weekList.forEach((element) {
      if(element.tapped==true){
        setState(() {
          element.tapped=false;
        });
      }
    });
  }
  Widget buildWeek(BuildContext context,WeeklyPlan weeklyPlan){

    return GestureDetector(
      onTap: (){
        setState(() {
          if(count==fastingDays){
            uncheckAll();
            setState(() {
              count=0;
            });
          }



          weeklyPlan.tapped=!weeklyPlan.tapped;
          if(weeklyPlan.tapped){

            count=count+1;
          }
          else{
            count=count-1;
          }
          if(count==1){
            planController.add(1);
          }
          print(count);
          addToList();



        });
      },
      child: Container(
        width: 30,
        height: 30,

        decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: (weeklyPlan.tapped)?HexColor("#DADADA"):HexColor("#4F4F4F")
        ),

        child: Center(
          child: Text(
            weeklyPlan.day,
            style: GoogleFonts.inter(
                color: (weeklyPlan.tapped)?HexColor("#12121E"):HexColor("#DADADA"),
                fontSize: 12,
                fontWeight: FontWeight.w800
            ),
          ),
        ),
      ),
    );
  }
}
