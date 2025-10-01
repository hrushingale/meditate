import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:meditation/BottomNav.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/Boxes.dart';
import '../model/DayCards.dart';
import '../model/SleepScheduleData.dart';


class TimeScreen extends StatefulWidget {

  static const route="/TimeScreen";

  const TimeScreen({Key? key}) : super(key: key);

  @override
  _TimeScreenState createState() => _TimeScreenState();
}

class _TimeScreenState extends State<TimeScreen> {

  TimeOfDay wakeUpTime=const TimeOfDay(hour: 07, minute: 00);
  TimeOfDay sleepTime=const TimeOfDay(hour: 23, minute: 00);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Future.delayed(Duration.zero,() => getWakeUpTime(),);

  }
  void sharedPrefs() async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboardingStatus', true);
  }


  void addTimeToDB(String key,int value) async{
    final box= await Hive.openBox('userDetails');
    box.put(key,value);
    // box.close();

    print("$key:"+value.toString()+"added in db");



  }

  Future addFirstEntry() async{
    final card=DayCards()
      ..dateTime=DateTime.now()
      ..title="Morning calm"
      ..image= "https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com/o/images%2Fcover.png?alt=media&token=26899eb5-03e5-4b5f-8e65-ef93f7294df5"
      ..time= 7
      ..tapped=false
      ..timeOfDay= "Before breakfast"
      ..hour=wakeUpTime.hour
      ..minutes=wakeUpTime.minute
      ..notes=""
      ..url="https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com/o/Calm%2Fmorning_calm.mp3?alt=media&token=96009eaa-2c53-411b-b1fb-4f0db1fb5e0a"
      ..startDate=DateTime.now()
      ..endDate=DateTime(2030,12,31)
      ..type="daily"
      ..weekly=[];


    final card1=DayCards()
      ..dateTime=DateTime.now()
      ..title="Mid-day Meditation"
      ..image= "https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com/o/images%2Fmusic_playlist.png?alt=media&token=d9eddc29-58a8-4223-9a50-7a8a0e5c4b00"
      ..time= 10
      ..tapped=false
      ..timeOfDay= "After lunch"
      ..hour=wakeUpTime.hour+5
      ..minutes=wakeUpTime.minute+5
      ..notes=""
      ..url="https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com/o/Calm%2Fmid_day_meditation.mp3?alt=media&token=39502cfc-8098-46fb-8f83-1266ce547749"
      ..startDate=DateTime.now()
      ..endDate=DateTime(2030,12,31)
      ..type="daily"
      ..weekly=[];

    final card2=DayCards()
      ..dateTime=DateTime.now()
      ..title="Sleep Time"
      ..image= "https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com/o/images%2Fmusic_playlist.png?alt=media&token=d9eddc29-58a8-4223-9a50-7a8a0e5c4b00"
      ..time= 8
      ..tapped=false
      ..timeOfDay= "Before bedtime"
      ..hour=sleepTime.hour
      ..minutes=sleepTime.minute
      ..notes=""
      ..url="https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com/o/Calm%2Fsleep_music.mp3?alt=media&token=79e7bfa4-0cd4-4d1e-bc8e-744694d72734"
      ..startDate=DateTime.now()
      ..endDate=DateTime(2030,12,31)
      ..type="daily"
      ..weekly=[];

    final dayCardsBox=Boxes.getDailyData();

    dayCardsBox.add(card);
    dayCardsBox.add(card1);
    dayCardsBox.add(card2);

    sharedPrefs();
    addSleepSchedule(DateTime.now());
    // Navigator.pushNamed(context, BottomNav.route);
    Navigator.pushNamedAndRemoveUntil(context, BottomNav.route, (route) => false);
  }
  TimeOfDay timeDiff(TimeOfDay one, TimeOfDay two) {
    var minutes = (one.hour * 60 + one.minute) - (two.hour * 60 + two.minute);

    if (minutes < 0) {
      minutes = (24 * 60) + minutes;
    }

    return TimeOfDay(hour: (minutes ~/ 60), minute: minutes % 60);
  }
  void addSleepSchedule(DateTime chosenDate) async {
    final timeBox = await Hive.openBox('userDetails');
    TimeOfDay? generalSleepTime,generalWakeUpTime;


    generalSleepTime = TimeOfDay(
        hour: timeBox.get('sleepHour'), minute: timeBox.get('sleepMinute'));
    generalWakeUpTime = TimeOfDay(
        hour: timeBox.get('wakeUpHour'), minute: timeBox.get('wakeUpMinute'));

    print("fetch sleep time:" + generalSleepTime.toString());
    print("fetch wake up time:" + generalWakeUpTime.toString());

    final box = Boxes.getSleepSchedule();
    final key = "${chosenDate.day}-${chosenDate.month}-${chosenDate.year}";

    final SleepScheduleData scheduleData = SleepScheduleData()
      ..dateTime = chosenDate
      ..sleepHour = generalSleepTime.hour
      ..sleepMin = generalSleepTime.minute
      ..wakeUpHour = generalWakeUpTime.hour
      ..wakeUpMin = generalWakeUpTime.minute
      ..diffHour = timeDiff(
          TimeOfDay(
              hour: generalWakeUpTime.hour,
              minute: generalWakeUpTime.minute),
          TimeOfDay(
              hour: generalSleepTime.hour,
              minute: generalSleepTime.minute))
          .hour
      ..diffMin = timeDiff(
          TimeOfDay(
              hour: generalWakeUpTime.hour,
              minute: generalWakeUpTime.minute),
          TimeOfDay(
              hour: generalSleepTime.hour,
              minute: generalSleepTime.minute))
          .minute;

    if (box.containsKey(key)) {
      print("present");

      SleepScheduleData? tempData = box.get(key);

      if (tempData!.dateTime.isAfter(DateTime.now())) {
        box.put(key, scheduleData);
      } else {
        print("this is before today's data");
      }
    } else {
      box.put(key, scheduleData);

      print("new entry added");
    }
    // getTimings();

  }
  void getWakeUpTime()async{

    TimeOfDay? newTime=await showGeneralDialog(
        context: context,
        barrierDismissible: false,
        barrierColor: Colors.transparent,


        pageBuilder:(context, animation, secondaryAnimation) =>
            TimePickerDialog(
                initialTime: wakeUpTime,
              helpText: "When do you usually wake up?",
              cancelText: "SKIP",
              confirmText: "CONTINUE",
            )
    );

    if(newTime==null){
      print("null");
    }
    else{
      setState(() {
        wakeUpTime=newTime;
      });
    }

    getSleepTime();

    addTimeToDB('wakeUpHour', wakeUpTime.hour);
    addTimeToDB('wakeUpMinute', wakeUpTime.minute);
    // getSleepTime();
  }

  void getSleepTime()async{

    TimeOfDay? newTime=await showGeneralDialog(
        context: context,
        barrierDismissible: false,
        barrierColor: Colors.transparent,


        pageBuilder:(context, animation, secondaryAnimation) =>
            TimePickerDialog(
              initialTime: sleepTime,
              helpText: "When do you usually sleep?",
              cancelText: "SKIP",
              confirmText: "CONTINUE",
            )
    );

    if(newTime==null){
      print("null");
    }
    else{
      setState(() {
        sleepTime=newTime;
      });
      print(sleepTime);
    }
    addTimeToDB('sleepHour', sleepTime.hour);
    addTimeToDB('sleepMinute', sleepTime.minute);
    addFirstEntry();



  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(

        backgroundColor: HexColor("#191927"),
        
      ),
    );
  }
}
