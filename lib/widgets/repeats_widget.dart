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
    print(selected);

  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          repeatsElement('Daily',0),
          repeatsElement('Weekly',1),
          repeatsElement('Monthly',2),
        ],
      ),
    );
  }


  Widget repeatsElement(String text,int value){

    return GestureDetector(
      onTap: (){
        setPlan(value);
        planController.add(value);
      },
      child: Container(
        width: MediaQuery.of(context).size.width*0.25,
        height: 40,

        decoration: BoxDecoration(
          color: (selected==value)?HexColor("#DF8D2E"):HexColor("#4F4F4F"),
          borderRadius: BorderRadius.circular(10)
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: GoogleFonts.inter(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: HexColor("#DADADA")
          ),


        ),

      ),
    );
    // return ListTile(
    //   visualDensity: VisualDensity(horizontal: 0, vertical: -4),
    //
    //   title: Text(
    //     text,
    //     style: GoogleFonts.inter(
    //         fontSize: 14,
    //         color: HexColor("#DADADA")
    //     ),),
    //   leading: Radio(
    //     value: value,
    //     groupValue: selected,
    //     activeColor: HexColor("#DADADA"),
    //
    //     onChanged: (int? value) {
    //       setState(() {
    //         selected = value!;
    //         print(selected);
    //
    //       });
    //
    //       planController.add(selected);
    //     },
    //   ),
    // );

  }
}
