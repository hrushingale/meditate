import 'package:cached_network_image/cached_network_image.dart';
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

  Stream<int> refreshStream;

  static const route="/meditationplaylist";
  MeditationPlaylistScreen({Key? key,required this.refreshStream}) : super(key: key);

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
    loadImages(musicCategories);

    // setState(() {
    //   status=1;
    // });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    getFirebasePlaylists();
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

  TextEditingController searchController=TextEditingController(text: "");
  FocusNode searchNode=FocusNode();
  bool searchTapped=false;
  List search=[];
  List<MusicCategory> searchCategory=[];

  void searchSound(String query){
    print(query);
    searchCategory.clear();

    if(query==""){
      searchCategory=[];
      setState(() {

      });
    }
    else{
      musicCategories.forEach((element) {
        searchCategory.add(MusicCategory(musicPlaylist: [], categoryLabel: element.categoryLabel));
        final elements=element.musicPlaylist.where(
                (element) {
              final soundTitle=element.title.toLowerCase();
              final input=query.toLowerCase();


              return soundTitle.contains(input);
            }


        ).toList();

        searchCategory.last.musicPlaylist=elements;
        setState(() {

        });

      });
      print(searchCategory.first.musicPlaylist.length);
    }




    //
    // final pureSoundsSearch=pureSounds.where((element) {
    //
    //   final soundTitle=element.title.toLowerCase();
    //   final input=query.toLowerCase();
    //
    //
    //   return soundTitle.contains(input);
    // }).toList();
    // final deepFocusSearch=deepFocus.where((element) {
    //
    //   final soundTitle=element.title.toLowerCase();
    //   final input=query.toLowerCase();
    //
    //
    //   return soundTitle.contains(input);
    // }).toList();
    // final natureSoundsSearch=natureSounds.where((element) {
    //
    //   final soundTitle=element.title.toLowerCase();
    //   final input=query.toLowerCase();
    //
    //
    //   return soundTitle.contains(input);
    // }).toList();
    //
    // setState(() {
    //   pureSounds=pureSoundsSearch;
    //   deepFocus=deepFocusSearch;
    //   natureSounds=natureSoundsSearch;
    //
    // });
  }

  @override
  Widget build(BuildContext context) {
    widget.refreshStream.listen((event) {
      print('hello');
      setState(() {

      });
    });

    return SafeArea(
      child: (status==1)?Scaffold(

        backgroundColor: HexColor("#191927"),
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 25,right: 20,bottom: 20),
                child: Column(
                  children: [
                    Row(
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
                        IconButton(onPressed: (){
                          setState(() {
                            searchTapped=!searchTapped;
                          });


                        },
                            icon: Icon(
                              Icons.search,
                              color: Colors.white,
                            )
                        )


                      ],
                    ),
                    searchTapped?TextField(

                      focusNode: searchNode,
                      autofocus: true,
                      controller: searchController,
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.w600,
                          color:HexColor("#DADADA")
                      ),


                      decoration: InputDecoration(



                          fillColor: HexColor("#222222"),
                          filled: true,

                          contentPadding: EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height*0.02,horizontal: 5),
                          prefixIcon: Container(
                              margin: const EdgeInsets.only(left: 10,right: 10),
                              child: Icon(Icons.search,color: HexColor("#D16835"),)),


                          prefixIconConstraints: const BoxConstraints(),
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: Colors.transparent),
                            borderRadius: BorderRadius.circular(20),
                          ),


                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: const BorderSide(width: 0,style: BorderStyle.none),
                          ),
                          hintText: "Search...",
                          hintStyle: GoogleFonts.roboto(
                              fontSize: 16,
                              color: HexColor("#DADADA").withOpacity(0.5)
                          )




                      ),

                      onChanged: (value){
                        setState(() {

                          searchSound(value);
                        });

                      },
                    ):Container(),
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
                      physics: BouncingScrollPhysics(),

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
                            child: BuildMusicPlaylist(music: card,tapped: false, showFav: true,),
                          ),
                        );

                      }),
                ):
                Center(
                    child:
                    Padding(
                      padding: const EdgeInsets.only(left: 20,right: 20,bottom: 20,top: 20),
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        height: 74,
                        decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.05),
                            border: Border.all(color: HexColor("#D16835"),width: 2),
                            borderRadius: BorderRadius.circular(10)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(

                                width:50,
                                height: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: HexColor("#2A2A2A"),
                                ),

                                child: Icon(Icons.favorite_border_rounded,color: HexColor("#D16835"),)

                            ),
                            SizedBox(width: 10,),
                            Text(
                              "Add sounds you like",
                              style: GoogleFonts.inter(
                                  fontWeight: FontWeight.bold,
                                  color: HexColor("#DADADA"),
                                  fontSize: 14
                              ),
                            )
                          ],
                        ),
                      ),
                    )

                );


              }),

              ListView.builder(
                  itemCount: (searchCategory.isEmpty)?musicCategories.length:searchCategory.length,
                  shrinkWrap: true,
                  physics: BouncingScrollPhysics(),
                  scrollDirection: Axis.vertical,

                  itemBuilder: (context, index) {
                    final playlist=(searchCategory.isEmpty)?musicCategories[index]:searchCategory[index];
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
                          height:(playlist.musicPlaylist.length!=0)?MediaQuery.of(context).size.height*0.28:0,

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
                                    child: BuildMusicPlaylist(music: item,tapped: false, showFav: true,),
                                  )
                              );


                            }),
                        ),


                      ],
                    );
                  }),

              SizedBox(height: 100,),


            ],

          ),
        ),


      ):LoadingScreen(),
    );
  }
}
