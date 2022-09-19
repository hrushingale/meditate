import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/main.dart';


class RepeatsWidget extends StatefulWidget {
  Stream<int> planStream;
   RepeatsWidget({Key? key,required this.planStream}) : super(key: key);

  @override
  _RepeatsWidgetState createState() => _RepeatsWidgetState();
}

class _RepeatsWidgetState extends State<RepeatsWidget> {
  List<int> radioButtons=[0,1];
  int selected=0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    widget.planStream.listen((event) {
      setPlan(event);
    });

  }


  void setPlan(int value){
    setState(() {
      selected=value;
    });

  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          repeatsElement('Daily',radioButtons[0]),
          repeatsElement('Weekly',radioButtons[1]),
        ],
      ),
    );
  }


  Widget repeatsElement(String text,int value){
    return ListTile(
      visualDensity: VisualDensity(horizontal: 0, vertical: -4),

      title: Text(
        text,
        style: GoogleFonts.inter(
            fontSize: 14,
            color: HexColor("#DADADA")
        ),),
      leading: Radio(
        value: value,
        groupValue: selected,
        activeColor: HexColor("#DADADA"),

        onChanged: (int? value) {
          setState(() {
            selected = value!;
            print(selected);

          });

          planController.add(selected);
        },
      ),
    );

  }
}
