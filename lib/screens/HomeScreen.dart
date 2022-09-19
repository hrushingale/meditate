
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
    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>BottomNav()));
  }



  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: HexColor("#191927"),
        floatingActionButton: CustomFloatingButton(),

        body: Stack(

          children: [
            Align(

                alignment: Alignment.bottomCenter,
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                    child: Padding(
                      padding: EdgeInsets.only(top: MediaQuery.of(context).size.height*0.15),
                      child: StartYourDay(

                        dateStream: dateController.stream, dayCardsStream: dayCardsController.stream,),
                    ))
            ),
            Column(
              children: [
                HomeScreenCalendar(),
                SvgPicture.asset("images/homescreen/coverphoto.svg",alignment: Alignment.topCenter,),
              ],
            ),
          ],
        ),


      ),
    );
  }

  
}
