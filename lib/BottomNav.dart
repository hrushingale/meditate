
import 'package:cached_network_image/cached_network_image.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/main.dart';
import 'package:meditation/model/Boxes.dart';
import 'package:meditation/screens/HomeScreen.dart';
import 'package:meditation/screens/LoadingScreen.dart';
import 'package:meditation/screens/MeditationPlaylistScreen.dart';
import 'package:meditation/screens/SettingsScreen.dart';
import 'package:meditation/widgets/CustomFloatingButton.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import 'model/DayCards.dart';
import 'model/MusicCategory.dart';


class BottomNav extends StatefulWidget {

  Stream<DateTime> dateStream;

  static const route='/';
  BottomNav({Key? key,required this.dateStream}) : super(key: key);

  @override
  _BottomNavState createState() => _BottomNavState();
}
List<MusicCategory> musicCategories=[];
// TimeOfDay? todaySleep,todayWakeUp;
class _BottomNavState extends State<BottomNav> {

  // void getTime(){
  //   final box=Boxes.getSleepSchedule();
  //   final element=box.values.singleWhere((element) => isSameDay(element.dateTime, DateTime.now()));
  //   todaySleep=TimeOfDay(hour: element.sleepHour, minute: element.sleepMin);
  //   todayWakeUp=TimeOfDay(hour: element.wakeUpHour, minute: element.wakeUpMin);
  //   print("today sleep:"+todaySleep.toString());
  //   print("today sleep:"+todayWakeUp.toString());
  //
  // }




  final GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  int _page=1;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // getFirebasePlaylists();
    // getTime();

    // setDate(chosenDate);
    dateController.add(DateTime.now());
    widget.dateStream.listen((event) {
      setDate(event);
    });




  }

  void setDate(DateTime value){
    setState(() {
      chosenDate=value;
    });
    setList();
  }

  DateFormat day=DateFormat('EEEE');
  DateTime chosenDate=DateTime.now();

  List<DayCards> cardsList=[];
  // void setList(List<DayCards> value){
  //   setState(() {
  //     cards=value;
  //   });
  //
  //   print("day cards stream set");
  //
  // }
  void setList(){

    final box=Boxes.getDailyData();
    final dailyCards=box.values.where((element) =>
    DateTime(element.dateTime.year,element.dateTime.month,element.dateTime.day)==
        DateTime(chosenDate.year,chosenDate.month,chosenDate.day)
        && element.type=="daily"
    ).toList().cast<DayCards>();

    final weeklyCards=box.values.where((element) =>
    element.type=="weekly" && element.weekly.contains(day.format(chosenDate)) && chosenDate.isAfter(element.startDate) && chosenDate.isBefore(element.endDate)
    ).toList().cast<DayCards>();

    final monthlyCards=box.values.where((element) =>
    element.type=="monthly"&&isSameDay(element.dateTime, chosenDate)
    ).toList().cast<DayCards>();
    
    
    cardsList=List.from(dailyCards)..addAll(weeklyCards)..addAll(monthlyCards);
    dayCardsController.add(cardsList);


  }

  // bool isLoading=true;











  final screens=[
    const SettingsScreen(),

    HomeScreen(),
    MeditationPlaylistScreen(refreshStream: refreshController.stream,),

  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(

      resizeToAvoidBottomInset: false,

      extendBody: true,
      // bottomNavigationBar: CurvedNavigationBar(
      //   key: _bottomNavigationKey,
      //   index: _page,
      //   height: 55.0,
      //   items:<Widget>[
      //     bottomNav("images/bottom_nav/settings.svg",0, "Settings"),
      //     bottomNav("images/bottom_nav/home.svg",1, "Home"),
      //     bottomNav("images/bottom_nav/meditation.svg",2, "Meditate"),
      //
      //   ],
      //   color: HexColor("#191927"),
      //   buttonBackgroundColor: HexColor("#DF8D2E"),
      //   backgroundColor:  HexColor("#191927"),
      //   animationCurve: Curves.easeInOut,
      //
      //
      //   animationDuration: const Duration(milliseconds: 200),
      //
      //   onTap: (index) async {
      //     setState(() {
      //       _page=index;
      //     });
      //     print(_page);
      //   },
      //   letIndexChange: (index) => true,
      // ),


      body: Stack(
        alignment: Alignment.bottomCenter,
          children: [
            screens[_page],
            CurvedNavigationBar(
              key: _bottomNavigationKey,
              index: _page,
              height: 50.0,
              items:<Widget>[
                bottomNav("images/bottom_nav/settings.svg",0, "Settings"),
                bottomNav("images/bottom_nav/home.svg",1, "Home"),
                bottomNav("images/bottom_nav/meditation.svg",2, "Meditate"),

              ],
              color: HexColor("#474747"),
              buttonBackgroundColor: HexColor("#DF8D2E"),
              backgroundColor:  Colors.transparent,
              animationCurve: Curves.easeInOut,


              animationDuration: const Duration(milliseconds: 200),

              onTap: (index) async {
                setState(() {
                  _page=index;
                });
                // if(_page==1){
                //   // print("jhkhkhjkhkjhk");
                //   // dateController.add(DateTime.now());
                //   // setState(() {
                //   //
                //   // });
                // }
                print(_page);
              },
              letIndexChange: (index) => true,
            )


          ],

      )

    );
  }
  Widget bottomNav(String imgAddress,int pageCheck, String label){
    return (pageCheck==_page)?Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(imgAddress,color:Colors.black,width: 15,height: 15),
        SizedBox(height: 2,),
        Text(label,style: GoogleFonts.inter(fontSize:8,color:
        Colors.black,fontWeight: FontWeight.w600),
          textAlign:
          TextAlign.center,

        ),

      ],
    ):Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(imgAddress,color:Colors.white,width: 15,height: 15,fit: BoxFit.cover),
        SizedBox(height: 5,),
        Text(label,style: GoogleFonts.inter(fontSize:8,color:
        Colors.white,fontWeight: FontWeight.w600),
          textAlign: TextAlign.center,),

      ],
    );
  }
}
