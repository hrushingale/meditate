import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/screens/PlayerScreen.dart';

import '../model/DayCards.dart';
import '../model/MusicCategory.dart';
import '../widgets/build_music_playlist.dart';


class SelectMeditation extends StatefulWidget {

  DayCards dayCards;

  SelectMeditation({Key? key,required this.dayCards}) : super(key: key);

  @override
  _SelectMeditationState createState() => _SelectMeditationState();
}

class _SelectMeditationState extends State<SelectMeditation> {
  List<MusicCategory> musicCategories=[];

  DatabaseReference databaseReference=FirebaseDatabase.instance.ref();
  int i=0;
  int count=0;

  DayCards selected=DayCards()
    ..image=""
    ..url=""
    ..title=""
    ..tapped=false
    ..timeOfDay=""
    ..type=""
    ..time=0
    ..minutes=0
    ..hour=0
    ..startDate=DateTime.now()
    ..endDate=DateTime.now()
    ..notes=""
    ..dateTime=DateTime.now()
    ..weekly=[]
  ;


  Future getFirebasePlaylists()async{
    await databaseReference.get().then((value) async {



      for(var element in value.children){
        print(element.key);
        musicCategories.add(MusicCategory(musicPlaylist: [], categoryLabel: element.key.toString()));
        await databaseReference.child(element.key.toString()).once().then((value) {
          for(var element in value.snapshot.children){
            print(element.key);

            for(var element in element.children){
              print("key:"+element.key.toString()+" value:"+element.value.toString());
              List<String> links=[];


              for(var items in element.children){

                links.add(items.value.toString());

              }

              setState(() {
                i++;
                musicCategories.last.musicPlaylist.add(

                    DayCards()
                      ..image=links[0]
                      ..url=links[1]
                      ..title=element.key.toString()
                      ..tapped=false
                      ..timeOfDay=""
                      ..time=0
                      ..type=""
                      ..minutes=0
                      ..hour=0
                      ..startDate=DateTime.now()
                      ..endDate=DateTime.now()
                      ..notes=""
                      ..dateTime=DateTime.now()
                      ..weekly=[]


                );

              });

            }
          }
        });
      }
    });
    print(musicCategories.last.musicPlaylist.last.title);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getFirebasePlaylists();
  }
  void uncheckAll(){
    setState(() {
      musicCategories.forEach((element) {
        element.musicPlaylist.forEach((element) {
          if(element.tapped){
            setState(() {
              element.tapped=false;
            });
          }
        });
      });
    });


  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: HexColor("#191927"),
        body: Stack(
          children: [

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    "Add your meditation habit",
                    style: GoogleFonts.rubik(
                        fontWeight: FontWeight.w500,
                        fontSize: 20,
                        color: Colors.white


                    ),


                  ),
                ),
                (musicCategories.isEmpty)?
                const Center(
                    child: CircularProgressIndicator()
                ):
                Container(
                  height: MediaQuery.of(context).size.height*0.75,
                  alignment: Alignment.center,

                  child: ListView.builder(

                      itemCount: musicCategories.length,
                      shrinkWrap: true,
                      physics: AlwaysScrollableScrollPhysics(),

                      itemBuilder: (context, index) {
                        final playlist=musicCategories[index];
                        return SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: Column(
                            children: [
                              Container(
                                alignment:Alignment.centerLeft,
                                padding: EdgeInsets.only(left: 25,bottom: 20),
                                child: Text(
                                  playlist.categoryLabel,

                                  style: GoogleFonts.rubik(

                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500

                                  ),



                                ),
                              ),
                              Wrap(
                                spacing: 20,
                                runAlignment: WrapAlignment.center,
                                children: playlist.musicPlaylist.map((item) {

                                  return GestureDetector(
                                      onTap: (){
                                        setState(() {
                                          uncheckAll();
                                          item.tapped=!item.tapped;
                                          if(item.tapped) {
                                            count++;
                                          }
                                          else{
                                            count=0;
                                          }
                                          selected=item;
                                        });
                                      },
                                      child: BuildMusicPlaylist(music: item, tapped: item.tapped, showFav: false,)
                                  );

                                }).toList(),
                              ),
                            ],
                          ),
                        );




                      }


                  ),
                ),
              ],
            ),




            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: (count>0)?SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: (){

                      widget.dayCards.url=selected.url;
                      widget.dayCards.image=selected.image;

                      widget.dayCards.save();

                      Navigator.pop(context);

                      Navigator.pop(context);
                      Navigator.push(context,MaterialPageRoute(builder: (context)=>PlayerScreen(dayCards: widget.dayCards)));



                    },
                    style: ElevatedButton.styleFrom(
                        primary: HexColor("#DF8D2E")
                    ),
                    child: Text("Add",style: GoogleFonts.inter(fontWeight: FontWeight.w600,fontSize: 18,color: HexColor("#12121E")),),
                  ),
                ):SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: (){

                      Fluttertoast.showToast(
                          msg: "Select one!",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                          timeInSecForIosWeb: 1,
                          backgroundColor: Colors.grey,
                          textColor: Colors.white,
                          fontSize: 16.0
                      );

                    },
                    style: ElevatedButton.styleFrom(
                        primary: Colors.white12
                    ),
                    child: Text("Play",style: GoogleFonts.inter(fontWeight: FontWeight.w600,fontSize: 18,color: Colors.white24),),
                  ),
                ),
              ),
            )
          ],

        ),

      ),
    );
  }
}
