import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:meditation/model/Boxes.dart';

class SleepScheduleWidget extends StatefulWidget {
  const SleepScheduleWidget({Key? key}) : super(key: key);

  @override
  _SleepScheduleWidgetState createState() => _SleepScheduleWidgetState();
}

class _SleepScheduleWidgetState extends State<SleepScheduleWidget> {

  TimeOfDay wakeUpTime=TimeOfDay(hour: 7, minute: 0);
  TimeOfDay sleepTime=TimeOfDay(hour: 23, minute: 0);
  int state=0;
  void fetchData() async{
    final box=await Hive.openBox('userDetails');
    setState(() {
      wakeUpTime=TimeOfDay(hour: box.get('wakeUpHour'),minute: box.get('wakeUpMinute'));
      sleepTime=TimeOfDay(hour: box.get('sleepHour'), minute: box.get('sleepMinute'));
      state=1;
    });

  }

  void updateMorningElements() async{

    final box=Boxes.getDailyData();
    final morning=box.values.where((element) => element.title=="Morning calm");

    for (var element in morning) {
      element.hour=wakeUpTime.hour;
      element.minutes=wakeUpTime.minute;
      element.save();
    }



  }

  void updateNightElements() async{
    final box=Boxes.getDailyData();
    final night=box.values.where((element) => element.title=="Sleep Time");
    for (var element in night) {
      element.hour=sleepTime.hour;
      element.minutes=sleepTime.minute;
      element.save();
    }

  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchData();
  }
  void addTimeToDB(String key,int value) async{
    final box= await Hive.openBox('userDetails');
    box.put(key,value);
    // box.close();

  }

  @override
  Widget build(BuildContext context) {
    return (state==1)?Padding(
      padding: const EdgeInsets.all(25.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: HexColor("#292951")),
          color: HexColor("#191927"),
          boxShadow: const [
            BoxShadow(

              blurRadius: 10,
            ),
          ],
        ),
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Sleep schedule",
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: HexColor("#DADADA")
            ),
            ),
            SizedBox(height: 10,),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                GestureDetector(
                  onTap: ()async{

                    TimeOfDay? newTime=await showTimePicker(context: context, initialTime: wakeUpTime);

                    if(newTime==null){
                      return;
                    }
                    else{
                      setState(() {
                        wakeUpTime=newTime;
                      });
                      addTimeToDB('wakeUpHour', wakeUpTime.hour);
                      addTimeToDB('wakeUpMinute', wakeUpTime.minute);
                      updateMorningElements();
                      // fetchData();
                    }
                  },

                    child: timeBlock(wakeUpTime, "images/sleep_schedule/wb_twighlight.svg")

                ),
                GestureDetector(

                  onTap: () async{
                    TimeOfDay? newTime=await showTimePicker(context: context, initialTime: sleepTime);

                    if(newTime==null){
                      return;
                    }
                    else{
                      setState(() {
                        sleepTime=newTime;
                      });
                      addTimeToDB('sleepHour', sleepTime.hour);
                      addTimeToDB('sleepMinute', sleepTime.minute);
                      updateNightElements();
                      // fetchData();

                    }
                  },

                    child: timeBlock(sleepTime, "images/sleep_schedule/hotel.svg")


                )
              ],


            )


          ],


        ),


      ),
    ):CircularProgressIndicator();
  }

  Widget timeBlock(TimeOfDay time,String img)=>Row(
    children: [
      SvgPicture.asset(img),
      SizedBox(width: 10,),
      Text(
        MaterialLocalizations.of(context).formatTimeOfDay(time),
        textHeightBehavior: TextHeightBehavior(),
        style: GoogleFonts.inter(
          fontWeight: FontWeight.w600,
          fontSize: 14,

          height: 2,
          shadows: [
            Shadow(
                color: HexColor("#DADADA"),
                offset: Offset(0, -5))
          ],
          color: Colors.transparent,
          decorationThickness: 3,
          decoration: TextDecoration.underline,
          decorationColor: HexColor("#DF8D2E"),


        ),
      ),
    ],
  );

}
