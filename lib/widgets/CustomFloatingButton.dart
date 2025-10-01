import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/main.dart';
import 'package:meditation/model/DayCards.dart';
import 'package:meditation/screens/MeditationHabitScreen.dart';

import '../screens/MeditationSelection.dart';

class CustomFloatingButton extends StatefulWidget {


  const CustomFloatingButton({Key? key}) : super(key: key);

  @override
  _CustomFloatingButtonState createState() => _CustomFloatingButtonState();
}

class _CustomFloatingButtonState extends State<CustomFloatingButton> with SingleTickerProviderStateMixin {

  bool isOpened = false;
  late AnimationController _animationController;
  late Animation<double> _animateIcon;
  late Animation<double> _translateButton;



  double _fabHeight = 56.0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _animationController = AnimationController(
      vsync: this, // the SingleTickerProviderStateMixin
      duration: Duration(milliseconds: 500),
    )..addListener(() {
      setState(() {

      });
    });

    _animateIcon =
        Tween<double>(begin: 0.0, end: 1.0).animate(_animationController);

    _translateButton = Tween<double>(
      begin: _fabHeight,
      end: -14.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Interval(
        0.0,
        0.6,
        curve: Curves.easeOut,
      ),
    ));
  }
  animate() {
    if (!isOpened) {
      _animationController.forward();


    } else {
      _animationController.reverse();



    }
    setState(() {

      isOpened = !isOpened;

    });

  }
  DayCards dayCards=DayCards()
    ..timeOfDay=""
    ..time=0
    ..minutes=0
    ..hour=0
    ..title=""
    ..dateTime=DateTime.now()
    ..image=""
    ..url=""
    ..notes=""
    ..tapped=false
    ..startDate=DateTime.now()
    ..endDate=DateTime(2030,12,31)
    ..type="daily"
    ..weekly=[];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.end,
      // alignment: Alignment.bottomRight,
      children: [
        AnimatedOpacity(
          opacity: isOpened?1:0,
          duration: Duration(milliseconds: 500),
          child: Transform(
              transform: Matrix4.translationValues(
                -21,
                _translateButton.value * 1,
                0.0,
              ),
              child: (isOpened)?floatingButtonMenu():Container()),
        ),
        FloatingActionButton(

          backgroundColor: HexColor("#0F0E0E"),
          foregroundColor: HexColor("#DF8D2E"),

          onPressed: animate,
          tooltip: 'Toggle',
          child: isOpened?Icon(Icons.close):Icon(Icons.add),
          shape: RoundedRectangleBorder(
            side: BorderSide(color: HexColor("#DF8D2E"),width: 1),
            borderRadius: BorderRadius.circular(100)
          ),

        ),
      ],
    );
  }
  Widget floatingButtonMenu()=>Container(
    width: MediaQuery.of(context).size.width*0.65,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: HexColor("#DF8D2E")),
      color: HexColor("#161719"),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        GestureDetector(
            onTap: (){
              setState(() {
                isOpened=false;
              });

              showModalBottomSheet(
                  backgroundColor: Colors.transparent,

                  context: context,
                  builder: (context) {

                print("tapped");
                return MeditationSelection(type: 'one-off',);
              });

            },
            child: menuElement("images/add_meditation/oneoff.svg","One-off meditation")
        ),
        Divider(color: HexColor("#DF8D2E"),thickness: 1),
        GestureDetector(

            onTap: (){
              setState(() {
                isOpened=false;
              });

              showModalBottomSheet(
                  backgroundColor: Colors.transparent,

                  context: context,
                  builder: (context) {

                    print("tapped");
                    return MeditationSelection(type: 'habit',);
                  });

              // showModalBottomSheet<dynamic>(
              //   isScrollControlled: true,
              //     backgroundColor: Colors.transparent,
              //
              //     context: context,
              //     builder: (context) {
              //
              //   print("tapped");
              //   return Wrap(children: [
              //     MeditationHabitScreen(durationStream: durationController.stream, dayCards: dayCards, editFlag: false,oneOff: false,)]);
              // });


            },
            child: menuElement("images/add_meditation/habit.svg","Meditation habit")

        ),

      ],
    ),
  );

  Widget menuElement(String icon,String title)=>ListTile(

    leading: SvgPicture.asset(icon),
    title: Text(
      title,
      style: GoogleFonts.inter(

          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: HexColor("#DF8D2E")
      ),

    ),
  );
}
