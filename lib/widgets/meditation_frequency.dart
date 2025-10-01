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


  int? selected=0;

  _selectDate(BuildContext context) async {
    final DateTime? selected = await showDatePicker(
      context: context,
      builder: (context, child) {
        return Theme(
          data: ThemeData().copyWith(
            colorScheme: ColorScheme.light(
              primary: HexColor("#D16835"),
              onPrimary: HexColor("#474747"),
              surface: HexColor("#D16835"),
              onSurface: Colors.white,



            ),







            dialogBackgroundColor: HexColor("#222222"),




          ),
          child: child!,
        );
      },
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
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          GestureDetector(
            onTap: (){
              setState(() {
                selected=0;
              });
            },
            child: Container(
              width: MediaQuery.of(context).size.width*0.15,
              height: 40,

              decoration: BoxDecoration(
                  color: (selected==0)?HexColor("#DF8D2E"):HexColor("#4F4F4F"),
                  borderRadius: BorderRadius.circular(10)
              ),
              alignment: Alignment.center,
              child: Text(
                "Never",
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  fontSize: 10,
                  color: HexColor("#DADADA")
                ),
              ),

            ),
          ),
          SizedBox(width: 10,),
          Expanded(
            child: GestureDetector(

              onTap: (){
                // setState(() {
                //   selected=1;
                // });
                // print("tapped");
                setState(() {
                  selected=1;

                });
                endsController.add(1);
                showDialog(context: context, builder: (BuildContext context)=>UpdateOccurrences(occurrences: occurences,));
              },
              child: Container(
                width: MediaQuery.of(context).size.width*0.25,
                height: 40,

                decoration: BoxDecoration(
                    color: (selected==1)?HexColor("#DF8D2E"):HexColor("#4F4F4F"),
                    borderRadius: BorderRadius.circular(10)
                ),
                alignment: Alignment.center,
                child: RichText(
                    text: TextSpan(
                      text: 'After ',
                      style: GoogleFonts.inter(

                          fontSize: 9,
                          color: HexColor("#DADADA"),
                        fontWeight: FontWeight.w600
                      ),
                      children: <TextSpan>[
                        TextSpan(

                          recognizer: TapGestureRecognizer()..onTap=(){
                            // print("tapped");
                            // setState(() {
                            //   selected=1;
                            //
                            // });
                            // endsController.add(1);
                            // showDialog(context: context, builder: (BuildContext context)=>UpdateOccurrences(occurrences: occurences,));

                          },

                          text: occurences.toString(),
                          style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: (selected==1)?HexColor("#DADADA"):HexColor("#DF8D2E"),
                              decoration: TextDecoration.underline
                          ),
                        ),
                        TextSpan(
                          text: ' occurences',
                          style: GoogleFonts.inter(
                              fontSize: 9,
                              color: HexColor("#DADADA"),
                              fontWeight: FontWeight.w600
                          ),
                        ),
                      ]


                    )


                  )

              ),
            ),
          ),

          SizedBox(width: 10,),
          GestureDetector(
            onTap: (){
              _selectDate(context);
              endsController.add(2);
              setState(() {
                selected=2;
              });
            },
            child: Container(
                width: MediaQuery.of(context).size.width*0.32,
                height: 40,

                decoration: BoxDecoration(
                    color: (selected==2)?HexColor("#DF8D2E"):HexColor("#4F4F4F"),
                    borderRadius: BorderRadius.circular(10)
                ),
                alignment: Alignment.center,
                padding: EdgeInsets.all(10),
                child: RichText(
            text: TextSpan(
                text: 'On ',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                    fontSize: 10,
                    color: HexColor("#DADADA")
                ),
                children: <TextSpan>[
                  TextSpan(
                    recognizer: TapGestureRecognizer()..onTap=(){
                      // _selectDate(context);
                      // endsController.add(2);
                      // setState(() {
                      //   selected=2;
                      // });

                    },
                    text: _dateFormat.format(selectedDate),
                    style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,

                        color: (selected==2)?HexColor("#DADADA"):HexColor("#DF8D2E"),
                        decoration: TextDecoration.underline
                    ),
                  ),
                ]


            )


      ),

            ),
          )


          // ListTile(
          //   visualDensity: VisualDensity(horizontal: 0, vertical: -4),
          //
          //   title: Text(
          //
          //     'Never',
          //     style: GoogleFonts.inter(
          //         fontSize: 14,
          //         color: HexColor("#DADADA")
          //     ),
          //   ),
          //
          //   leading: Radio(
          //     activeColor: HexColor("#DADADA"),
          //     value: radioButtons[0],
          //     groupValue: selected,
          //     onChanged: (int? value) {
          //       setState(() {
          //         selected = value!;
          //         print(selected);
          //
          //       });
          //       endsController.add(selected!);
          //
          //     },
          //   ),
          // ),
          // ListTile(
          //   visualDensity: VisualDensity(horizontal: 0, vertical: -4),
          //
          //   title: RichText(
          //     text: TextSpan(
          //       text: 'After ',
          //       style: GoogleFonts.inter(
          //           fontSize: 14,
          //           color: HexColor("#DADADA")
          //       ),
          //       children: <TextSpan>[
          //         TextSpan(
          //
          //           recognizer: TapGestureRecognizer()..onTap=(){
          //             print("tapped");
          //             setState(() {
          //               selected=1;
          //
          //             });
          //             endsController.add(1);
          //             showDialog(context: context, builder: (BuildContext context)=>UpdateOccurrences(occurrences: occurences,));
          //
          //           },
          //
          //           text: occurences.toString(),
          //           style: GoogleFonts.inter(
          //               fontSize: 14,
          //               color: HexColor("#DF8D2E"),
          //               decoration: TextDecoration.underline
          //           ),
          //         ),
          //         TextSpan(
          //           text: ' occurences',
          //           style: GoogleFonts.inter(
          //               fontSize: 14,
          //               color: HexColor("#DADADA")
          //           ),
          //         ),
          //       ]
          //
          //
          //     )
          //
          //
          //   ),
          //   leading: Radio(
          //     activeColor: HexColor("#DADADA"),
          //     value: radioButtons[1],
          //     groupValue: selected,
          //     onChanged: (int? value) {
          //       setState(() {
          //         selected = value!;
          //         print(selected);
          //       });
          //       endsController.add(selected!);
          //
          //     },
          //   ),
          // ),
          // ListTile(
          //   visualDensity: VisualDensity(horizontal: 0, vertical: -4),
          //
          //   title: RichText(
          //       text: TextSpan(
          //           text: 'On ',
          //           style: GoogleFonts.inter(
          //               fontSize: 14,
          //               color: HexColor("#DADADA")
          //           ),
          //           children: <TextSpan>[
          //             TextSpan(
          //               recognizer: TapGestureRecognizer()..onTap=(){
          //                 _selectDate(context);
          //                 endsController.add(2);
          //                 setState(() {
          //                   selected=2;
          //                 });
          //
          //               },
          //               text: _dateFormat.format(selectedDate),
          //               style: GoogleFonts.inter(
          //                   fontSize: 14,
          //                   color: HexColor("#DF8D2E"),
          //                   decoration: TextDecoration.underline
          //               ),
          //             ),
          //           ]
          //
          //
          //       )
          //
          //
          //   ),
          //   leading: Radio(
          //     value: radioButtons[2],
          //     activeColor: HexColor("#DADADA"),
          //     groupValue: selected,
          //     onChanged: (int? value) {
          //       setState(() {
          //         selected = value!;
          //         print(selected);
          //       });
          //       endsController.add(selected!);
          //
          //     },
          //   ),
          // ),
        ],
      ),
    );
  }
}
