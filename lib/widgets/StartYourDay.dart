
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:meditation/main.dart';
import 'package:meditation/model/Boxes.dart';
import 'package:meditation/widgets/WidgetCard.dart';
import 'package:meditation/widgets/sleep_schedule.dart';
import 'package:meditation/widgets/slidable_widget.dart';

import '../model/DayCards.dart';
import '../screens/MeditationHabitScreen.dart';
import 'package:intl/intl.dart';
import '../screens/PlayerScreen.dart';
import 'DashedLine.dart';

class StartYourDay extends StatefulWidget {

  Stream<DateTime> dateStream;
  Stream<List> dayCardsStream;

  StartYourDay({Key? key,required this.dateStream,required this.dayCardsStream}) : super(key: key);

  @override
  _StartYourDayState createState() => _StartYourDayState();
}

class _StartYourDayState extends State<StartYourDay> with SingleTickerProviderStateMixin {

  DateTime selectedDate=DateTime.now();
  DateFormat day=DateFormat('EEEE');

  List? cardsList;
  bool reset=true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    animation=AnimationController(vsync: this,duration: Duration(milliseconds: 250),animationBehavior: AnimationBehavior.preserve);
    animation.forward();


    widget.dateStream.listen((event) {

        setDate(event);

    });

    widget.dayCardsStream.listen((event) {
      setList(event);
    });
  }

  void setList(List value){
    setState(() {

      cardsList=value;
    });
  }

  void setDate(DateTime value){
    setState(() {
      selectedDate=value;
    });

    animation.reset();
    animation.forward();
  }
  late AnimationController animation;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SleepScheduleWidget(),
        SlideTransition(
          position: Tween(
            begin: Offset(0, 1),
        end: Offset(0, 0))
            .animate(animation),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 25,left: 25,right: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                ValueListenableBuilder<Box<DayCards>>(valueListenable: Boxes.getDailyData().listenable(), builder: (context,box,_){

                  final dailyCards=box.values.where((element) =>
                  DateTime(element.dateTime.year,element.dateTime.month,element.dateTime.day)==DateTime(selectedDate.year,selectedDate.month,selectedDate.day)
                      && element.type=="daily"
                  ).toList().cast<DayCards>();

                  final weeklyCards=box.values.where((element) =>
                   element.type=="weekly" && element.weekly.contains(day.format(selectedDate))
                  ).toList().cast<DayCards>();


                  final cards=List.from(dailyCards)..addAll(weeklyCards);

                  return ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),

                      itemCount: cards.length,
                      itemBuilder: (context,index){

                        cards.sort((obj1,obj2) {
                          return (obj1.hour*60+obj1.minutes).compareTo(obj2.hour*60+obj2.minutes);
                        });





                        final daycard=cards[index];
                        return listContent(daycard,index,cards.length);

                      });

                }),
                const SizedBox(height: 50,)
              ],

            ),
          ),
        ),
      ],
    );
  }

  Widget listContent(DayCards daycard,int index,int length)=>Row(

      children: [
        Stack(
          alignment: Alignment.center,
          children:[
            (length>1)?CustomPaint(
                foregroundPainter: DashedLinePainter(state: daycard.tapped,index: index,length: length,height: MediaQuery.of(context).size.height),
                child: Container(
                    width: 5,
                    color: Colors.transparent,
                    height: (index==0)?110:(index==length-1)?30:110
                )
            ):Container(),
            Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: daycard.tapped?HexColor("#DF8D2E"):HexColor("#DADADA")
                ),

            ),
          ],),
        SizedBox(width: 10,),
        Expanded(
          child: Slidable(
            enabled: (index!=0&&index!=length-1)?true:false,
            endActionPane: ActionPane(
              motion: ScrollMotion(),
              extentRatio: 0.7,
              children: [

                Builder(
                  builder:(context){
                    return GestureDetector(
                        onTap:(){
                          showModalBottomSheet<dynamic>(
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,

                              context: context,
                              builder: (context) {

                                print("tapped");
                                return Wrap(
                                    children: [
                                      MeditationHabitScreen(
                                        durationStream: durationController.stream, dayCards: daycard, editFlag: true, oneOff: false,)

                                    ]
                                );
                              });
                          Slidable.of(context)!.close();
                        },

                        child: Padding(
                          padding: const EdgeInsets.only(left: 10,right: 5),
                          child: SlidableElement(icon: const Icon(Icons.edit),label: 'Edit',),
                        )

                    );

                  }

                ),

                Builder(
                  builder: (context) {
                    return GestureDetector(

                      onTap: (){

                        setState(() {
                          daycard.delete();
                          // reset=!reset;
                          Slidable.of(context)!.close();

                        });

                      },

                        child: Padding(
                          padding: const EdgeInsets.only(left: 5.0,right: 10),
                          child: SlidableElement(icon: Icon(Icons.delete),label: 'Delete',),
                        )


                    );
                  }
                ),
              ],
            ),
            child: GestureDetector(

              onTap:(){
                setState(() {
                  // print(daycard.endDate);
                  // print(daycard.weekly);
                  // print(daycard.startDate);
                  // print(daycard.type);
                  // print("minutes:"+daycard.minutes.toString());
                  // print("hours:"+daycard.hour.toString());
                  // print(daycard.time);
                  // print(daycard.notes);
                  // print(daycard.tapped);
                  // print(daycard.url);
                  // print(daycard.image);
                  // print("prime date:"+daycard.dateTime.toString());
                  // print(daycard.title);
                  // print(daycard.timeOfDay);
                  // print("fav:"+daycard.fav.toString());


                });
                (DateTime(daycard.dateTime.year,daycard.dateTime.month,daycard.dateTime.day)==
                     DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day))?
                Navigator.push(context,
                    MaterialPageRoute(

                      builder: (context)=>PlayerScreen(dayCards: daycard,),


                    )

                ):
                  Fluttertoast.showToast(
                    msg: "Not today's card!",
                    toastLength: Toast.LENGTH_SHORT,
                    gravity: ToastGravity.BOTTOM,
                    timeInSecForIosWeb: 1,
                    backgroundColor: Colors.grey,
                    textColor: Colors.white,
                    fontSize: 16.0
                );



                // daycard.save();

              },
              child:WidgetCard(dayCards: daycard)
              ,
            ),
          ),
        ),

      ]
  );
}
