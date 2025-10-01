import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/main.dart';


class UpdateOccurrences extends StatefulWidget {

  int occurrences;
  UpdateOccurrences({Key? key,required this.occurrences}) : super(key: key);

  @override
  _UpdateOccurrencesState createState() => _UpdateOccurrencesState();
}

class _UpdateOccurrencesState extends State<UpdateOccurrences> {
  TextEditingController textEditingController=TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    textEditingController.text=widget.occurrences.toString();
  }


  @override
  Widget build(BuildContext context) {
    return Stack(

        alignment: Alignment.center,

        children:[

          Container(
            width: MediaQuery.of(context).size.width*0.6,

            height: MediaQuery.of(context).size.height*0.3,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: HexColor("#272A2F"),
            ),
            child: Scaffold(
              resizeToAvoidBottomInset: false,
              backgroundColor: HexColor("#272A2F"),
              body: Column(
                children: [

              Container(
              width: MediaQuery.of(context).size.width,
              height: 75,
              color: HexColor("#222222"),
              child: TextField(
                autofocus: true,
                cursorColor: HexColor("#DF8D2E"),
                decoration: InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: HexColor("#DF8D2E")),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: HexColor("#DF8D2E")),
                  ),
                ),

                controller: textEditingController,
                textAlign: TextAlign.center,
                keyboardType: TextInputType.number,
                style: GoogleFonts.inter(
                  color: HexColor("#DF8D2E"),
                  fontSize: 48,
                  fontWeight: FontWeight.w600,

                ),)),


                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: SizedBox(
                      width: 380,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: (){

                          occurrenceController.add(int.parse(textEditingController.text));

                          Navigator.pop(context);
                        },
                        child: Text("Continue",style: GoogleFonts.inter(textStyle: const TextStyle(fontSize: 18,color: Colors.white,fontWeight: FontWeight.bold)),),
                        style: ElevatedButton.styleFrom(
                            primary: HexColor("#DF8D2E"),

                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5)
                            )
                        ),

                      ),
                    ),
                  )



                ],


              ),

            ),

          ),
        ]


    );
  }
}
