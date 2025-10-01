import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/main.dart';
import 'package:meditation/model/DayCards.dart';
import 'package:meditation/screens/LoadingScreen.dart';

import '../model/MusicCategory.dart';
import '../widgets/PreSelectModalSheet.dart';
import '../widgets/build_music_playlist.dart';

class PreSelectMeditationScreen extends StatefulWidget {

  String type;

  static const route='/preselectmeditation';

  PreSelectMeditationScreen({Key? key,required this.type}) : super(key: key);

  @override
  _PreSelectMeditationScreenState createState() => _PreSelectMeditationScreenState();
}

class _PreSelectMeditationScreenState extends State<PreSelectMeditationScreen> {


  List<MusicCategory> musicCategories=[];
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

  DatabaseReference databaseReference=FirebaseDatabase.instance.ref();
  int i=0;
  int count=0;
  int status=0;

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
    // setState(() {
    //   status=1;
    // });
    loadImages(musicCategories);
  }


  Future loadImages(List<MusicCategory> dayCards) async{

    // loading=true;
    print("yolo");


    // isLoading=true;

    dayCards.forEach((element) async {
      await Future.wait(element.musicPlaylist.map((urlImage) => cacheImage(context,urlImage.image)).toList());

    });

    // await Future.wait(dayCards.map((urlImage) => cacheImage(context,urlImage.image)).toList());


    // imageLoadController.add(1);


    // dayCardsController.add(cards);
    status=1;
    setState(() {

    });


  }

  Future cacheImage(BuildContext context,String urlImage){

    return precacheImage(CachedNetworkImageProvider(urlImage), context);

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
      child: (status==1)?Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: HexColor("#191927"),
        body: Stack(
          children: [

            SingleChildScrollView(
              child: Column(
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

                  Container(
                    alignment: Alignment.center,



                    child: ListView.builder(
                        itemCount: musicCategories.length,
                        shrinkWrap: true,
                        physics: BouncingScrollPhysics(),
                        scrollDirection: Axis.vertical,

                        itemBuilder: (context, index) {
                          final playlist=musicCategories[index];
                          print(playlist);

                          return Column(


                            children: [
                              Container(
                                alignment:Alignment.centerLeft,
                                padding: EdgeInsets.only(left: 25,bottom: 20),
                                child: Text(
                                  playlist.categoryLabel,

                                  style: GoogleFonts.rubik(

                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500

                                  ),
                                ),
                              ),
                              Container(
                                height: MediaQuery.of(context).size.height*0.3,
                                alignment:Alignment.centerLeft,
                                padding: EdgeInsets.only(left: 10),

                                child: ListView.builder(

                                    itemCount: playlist.musicPlaylist.length,
                                    scrollDirection: Axis.horizontal,
                                    shrinkWrap: true,
                                    physics: BouncingScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      final item=playlist.musicPlaylist[index];
                                      return GestureDetector(
                                          onTap: (){
                                            print('image url'+item.image);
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
                                          child: Padding(
                                            padding: const EdgeInsets.only(left: 15.0,right: 15),
                                            child: BuildMusicPlaylist(music: item,tapped: item.tapped, showFav: false,),
                                          )
                                      );


                                    }),
                              ),


                            ],
                          );
                        }),
                  ),
                ],
              ),
            ),




            (count>0)?Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: (){
                      showModalBottomSheet<dynamic>(
                          backgroundColor: Colors.transparent,
                          isScrollControlled: true,

                          context: context,
                          builder: (context) {

                            print("tapped");
                            return Padding(
                              padding: MediaQuery.of(context).viewInsets,
                              child: Wrap(children: [
                                PreSelectModalSheet(
                                  musicPlaylist:  selected,
                                  dateStream: dateController.stream, type: widget.type,)
                              ]),
                            );
                          });
                      // if(count>0){
                      //
                      //
                      // }
                      // else{
                      //   Fluttertoast.showToast(
                      //       msg: "Select one!",
                      //       toastLength: Toast.LENGTH_SHORT,
                      //       gravity: ToastGravity.BOTTOM,
                      //       timeInSecForIosWeb: 1,
                      //       backgroundColor: Colors.grey,
                      //       textColor: Colors.white,
                      //       fontSize: 16.0
                      //   );
                      // }



                    },
                    style: ElevatedButton.styleFrom(
                        primary: HexColor("#DF8D2E")
                    ),
                    child: Text("Add",style: GoogleFonts.inter(fontWeight: FontWeight.w600,fontSize: 18,color: HexColor("#12121E")),),
                  ),
                )
              ),
            ):Container()
          ],

        ),

      ):LoadingScreen(),
    );
  }
}
