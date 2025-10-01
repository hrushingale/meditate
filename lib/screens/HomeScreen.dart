
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/BottomNav.dart';
import 'package:meditation/api/notification_api.dart';
import 'package:meditation/main.dart';
import 'package:meditation/widgets/CustomFloatingButton.dart';
import 'package:meditation/widgets/StartYourDay.dart';
import 'package:meditation/widgets/homescreen_calendar.dart';


class HomeScreen extends StatefulWidget {

  static const route='/homescreen';

  HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}



class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    dateController.add(DateTime.now());




  NotificationApi.init(initScheduled: true);

    NotificationApi.showScheduleNotification(

      title: "Start your day with morning meditation!",
      body: "",
      payload: "", hours: 7, minutes: 00, seconds: 00, id: 1,

    );

    NotificationApi.showScheduleNotification(
      title: "Fall asleep with a calming music!",
      body: "",
      payload: "", hours: 22, minutes: 00, seconds: 00, id: 2,
    );
    
    print("initialized with todays date and notification");

  }

  void listenNotifications() {
    NotificationApi.onNotifications.stream.listen(onClickedNotification);
  }

  void onClickedNotification(String? payload){
    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>BottomNav(dateStream: dateController.stream,)));
  }





  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: HexColor("#191927"),
        floatingActionButton: Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).size.height*0.1),
          child: Stack(

              children:[

                CustomFloatingButton()
              ]

          ),
        ),

        body: Stack(

          children: [
            Positioned(
              left: MediaQuery.of(context).size.width*0.47,
              top: MediaQuery.of(context).size.height*0.58,
              child: Container(


                width: MediaQuery.of(context).size.width*0.8,
                height: MediaQuery.of(context).size.height*0.4,
                decoration: BoxDecoration(
                    gradient: RadialGradient(

                        colors: [
                          HexColor("#D16835").withOpacity(0.5),

                          HexColor("#D16835").withOpacity(0),
                        ]
                    )
                ),






              ),
            ),


            SingleChildScrollView(
              physics: BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.only(top: MediaQuery.of(context).size.height*0.13),
                  child: StartYourDay(

                    dateStream: dateController.stream, dayCardsStream: dayCardsController.stream,),
                )),
            Column(
              children: [
                HomeScreenCalendar(),
              ],
            ),
          ],
        ),


      ),
    );
  }

  
}
