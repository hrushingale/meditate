import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:meditation/model/MusicCategory.dart';

import '../model/Boxes.dart';
import '../model/DayCards.dart';
import '../widgets/build_music_playlist.dart';
import 'LoadingScreen.dart';
import 'PlayerScreen.dart';

class MeditationPlaylistScreen extends StatefulWidget {

  static const route="/meditationplaylist";
  const MeditationPlaylistScreen({Key? key}) : super(key: key);

  @override
  _MeditationPlaylistScreenState createState() => _MeditationPlaylistScreenState();
}

class _MeditationPlaylistScreenState extends State<MeditationPlaylistScreen> {

  List<MusicCategory> musicCategories=[];
  DatabaseReference databaseReference=FirebaseDatabase.instance.ref();
  int i=0;
  String url="";
  int status=0;
  String image="";
  Future getFirebasePlaylists()async{
    await databaseReference.get().then((value) async {



      for(var element in value.children){
        print(element.key);
        musicCategories.add(MusicCategory(musicPlaylist: [], categoryLabel: element.key.toString()));
        await databaseReference.child(element.key.toString()).once().then((value) {
          for(var element in value.snapshot.children){
            print(element.key);

            for(var element in element.children){
              print("key:"+element.key.toString()+" value1:"+element.value.toString());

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
                  ..type=""
                  ..minutes=0
                  ..hour=0
                  ..startDate=DateTime.now()
                  ..endDate=DateTime.now()
                  ..notes=""
                  ..dateTime=DateTime.now()
                  ..weekly=[]);


              });
            }
          }
        });
      }
    });
    print(musicCategories.last.musicPlaylist.last.title);

    setState(() {
      status=1;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getFirebasePlaylists();
  }





  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: (status==1)?Scaffold(

        backgroundColor: HexColor("#191927"),
        body: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 25,right: 20,bottom: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Meditation",
                      style: GoogleFonts.rubik(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.white
                      )

                    ),
                    IconButton(onPressed: (){}, icon: Icon(Icons.search,color: Colors.white,))


                  ],
                ),
              ),
              SvgPicture.asset("images/homescreen/coverphoto.svg",alignment: Alignment.topCenter,),
              Padding(
                padding: const EdgeInsets.only(left: 25,right: 20,top: 20),
                child: Text(
                    "Liked by you",
                    style: GoogleFonts.rubik(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white
                    )

                ),
              ),
              ValueListenableBuilder<Box<DayCards>>(
                  valueListenable: Boxes.getDailyData().listenable(),
                  builder: (context,box,_){
                final cards=box.values.where((element) =>
               element.fav==true
                ).toList().cast<DayCards>();

                return (cards.isNotEmpty)?Container(
                  height:MediaQuery.of(context).size.height*0.28,
                  child: ListView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      physics: NeverScrollableScrollPhysics(),

                      itemCount: cards.length,
                      itemBuilder: (context,index){




                        final card=cards[index];
                        return GestureDetector(
                          onTap: (){
                            print('music url'+card.url);
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>PlayerScreen(dayCards: card, )));
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(left: 15.0,right: 15,top: 20),
                            child: BuildMusicPlaylist(music: card,tapped: false),
                          ),
                        );

                      }),
                ):Center(child: Padding(
                  padding: const EdgeInsets.only(top: 15.0,bottom: 15),
                  child: Text("No liked meditations!",style: GoogleFonts.rubik(fontSize: 16,color: HexColor("#474747")),),
                ));


              }),

              ListView.builder(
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
                          alignment:Alignment.centerLeft,
                          padding: EdgeInsets.only(left: 10),
                          height:MediaQuery.of(context).size.height*0.28,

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
                                    Navigator.push(context, MaterialPageRoute(builder: (context)=>PlayerScreen(dayCards: item,)));

                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 15.0,right: 15),
                                    child: BuildMusicPlaylist(music: item,tapped: false,),
                                  )
                              );


                            }),
                        ),


                      ],
                    );
                  }),


            ],

          ),
        ),


      ):LoadingScreen(),
    );
  }
}
