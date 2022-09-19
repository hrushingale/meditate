import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/main.dart';
import 'package:meditation/widgets/UpdateOccurrences.dart';

class MeditationFrequency extends StatefulWidget {

  Stream<int> occurrences;

  MeditationFrequency({Key? key,required this.occurrences}) : super(key: key);

  @override
  _MeditationFrequencyState createState() => _MeditationFrequencyState();
}

class _MeditationFrequencyState extends State<MeditationFrequency> {

  bool never=true;
  int occurences=10;
  DateFormat _dateFormat=DateFormat('dd MMM yyyy');

  DateTime firstDate=DateTime.now();
  DateTime selectedDate=DateTime.now();
  DateTime originalSelectedDate=DateTime.now();

  List<int> radioButtons=[0,1,2];
  int? selected=0;

  _selectDate(BuildContext context) async {
    final DateTime? selected = await showDatePicker(
      context: context,
      initialDate: firstDate,
      firstDate: firstDate,
      lastDate: DateTime(2032),

    );
    if (selected != null && selected != selectedDate) {
      setState(() {
        selectedDate = selected;
      });

    }
    endDateController.add(selectedDate);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    widget.occurrences.listen((event) {
      setOccur(event);
    });



  }

  void setOccur(int value){
    setState(() {
      occurences=value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ListTile(
            visualDensity: VisualDensity(horizontal: 0, vertical: -4),

            title: Text(

              'Never',
              style: GoogleFonts.inter(
                  fontSize: 14,
                  color: HexColor("#DADADA")
              ),
            ),

            leading: Radio(
              activeColor: HexColor("#DADADA"),
              value: radioButtons[0],
              groupValue: selected,
              onChanged: (int? value) {
                setState(() {
                  selected = value!;
                  print(selected);

                });
                endsController.add(selected!);

              },
            ),
          ),
          ListTile(
            visualDensity: VisualDensity(horizontal: 0, vertical: -4),

            title: RichText(
              text: TextSpan(
                text: 'After ',
                style: GoogleFonts.inter(
                    fontSize: 14,
                    color: HexColor("#DADADA")
                ),
                children: <TextSpan>[
                  TextSpan(

                    recognizer: TapGestureRecognizer()..onTap=(){
                      print("tapped");
                      setState(() {
                        selected=1;

                      });
                      endsController.add(1);
                      showDialog(context: context, builder: (BuildContext context)=>UpdateOccurrences(occurrences: occurences,));

                    },

                    text: occurences.toString(),
                    style: GoogleFonts.inter(
                        fontSize: 14,
                        color: HexColor("#DF8D2E"),
                        decoration: TextDecoration.underline
                    ),
                  ),
                  TextSpan(
                    text: ' occurences',
                    style: GoogleFonts.inter(
                        fontSize: 14,
                        color: HexColor("#DADADA")
                    ),
                  ),
                ]


              )


            ),
            leading: Radio(
              activeColor: HexColor("#DADADA"),
              value: radioButtons[1],
              groupValue: selected,
              onChanged: (int? value) {
                setState(() {
                  selected = value!;
                  print(selected);
                });
                endsController.add(selected!);

              },
            ),
          ),
          ListTile(
            visualDensity: VisualDensity(horizontal: 0, vertical: -4),

            title: RichText(
                text: TextSpan(
                    text: 'On ',
                    style: GoogleFonts.inter(
                        fontSize: 14,
                        color: HexColor("#DADADA")
                    ),
                    children: <TextSpan>[
                      TextSpan(
                        recognizer: TapGestureRecognizer()..onTap=(){
                          _selectDate(context);
                          endsController.add(2);
                          setState(() {
                            selected=2;
                          });

                        },
                        text: _dateFormat.format(selectedDate),
                        style: GoogleFonts.inter(
                            fontSize: 14,
                            color: HexColor("#DF8D2E"),
                            decoration: TextDecoration.underline
                        ),
                      ),
                    ]


                )


            ),
            leading: Radio(
              value: radioButtons[2],
              activeColor: HexColor("#DADADA"),
              groupValue: selected,
              onChanged: (int? value) {
                setState(() {
                  selected = value!;
                  print(selected);
                });
                endsController.add(selected!);

              },
            ),
          ),
        ],
      ),
    );
  }
}
