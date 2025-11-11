import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:myplaces/detailpage.dart';
import 'package:myplaces/myplaces.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<Myplaces> myList = []; //Used to store the API data
  List<Myplaces> popularList = [];
  @override
  void initState() {
    super.initState();
    getDataFromAPI(); //Only run function one time after navigate to this page.
  }
  late double screenHeight, screenWidth;
  String status = "";
  @override
  Widget build(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;
    if (screenWidth > 600) {
      screenWidth = 600;
    } else {
      screenWidth = screenWidth;
    }
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Malaysia Places',
          style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: SizedBox(
          width: screenWidth,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              myList.isEmpty
                  ? SizedBox(
                      child: Center(
                        child: Column(
                          children: [
                            Text(status,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,)),
                            CircularProgressIndicator()
                          ],
                        ),
                      ),
                    )
                  : Expanded(
                      child: ListView.builder(
                        itemCount: myList.length,
                        itemBuilder: (context, index) {
                          String placeName = myList[index].name;
                          String state = myList[index].state;
                          String category = myList[index].category;
                          String imageUrl = myList[index].image_url;
                          String rating = myList[index].rating;
                          return Card(
                            elevation: 5,
                            color: Colors.white,
                            shadowColor: Colors.grey,
                            margin: EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 20,
                            ),
                            child: GestureDetector(
                              child: Container(
                                padding: const EdgeInsets.fromLTRB(10,10,10,10),
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: Image.network(
                                      imageUrl,
                                      width: 140,
                                      height: 120,
                                      fit: BoxFit.fill,
                                      //Reference
                                      //https://api.flutter.dev/flutter/widgets/Image/loadingBuilder.html
                                      //https://api.flutter.dev/flutter/widgets/Image/errorBuilder.html
                                      loadingBuilder:(context, child, loadingProgress) {
                                            if (loadingProgress == null) return child;
                                            return ClipRRect(
                                              borderRadius: BorderRadius.circular(20),
                                              child: Image.asset('assets/images/blur_loading.jpg',
                                              width: 140,
                                              height: 120,
                                              fit: BoxFit.fill
                                              ),
                                            );
                                          },
                                      errorBuilder: (context, exception, stackTrace) {
                                        return ClipRRect(
                                              borderRadius: BorderRadius.circular(20),
                                              child: Image.asset('assets/images/broken_pic.png',
                                              width: 140,
                                              height: 120,
                                              fit: BoxFit.fill
                                              ),
                                            );
                                      },
                                    ),
                                    ),
                                    Container(
                                      width: 210,
                                      padding: const EdgeInsets.all(10),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(placeName,style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,height: 1)),
                                          Text(category,style: TextStyle(fontSize: 16,color: Colors.teal)),
                                          SizedBox(height: 10,),
                                          Row(
                                            children: [
                                              Icon(Icons.location_on,color: Colors.blueAccent,),
                                              Text(state,style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold, color: Colors.blueAccent)),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Icon(Icons.star,color: Colors.yellow,),
                                              Text(rating,style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold, color: Colors.black54)),
                                            ],
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              onTap: (){
                                if(!mounted) return;
                                Navigator.push(
                                  context, MaterialPageRoute(builder: (context)=> DetailPage(
                                  myplaces: myList[index],
                                )));
                              },
                            )
                          );
                        },
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> getDataFromAPI() async {
    myList = [];
    status = 'Loading...';
    setState(() {});
    try{
    await http
        .get(
          Uri.parse(
            'https://slumberjer.com/teaching/a251/locations.php?state=&category=&name=',
          ),
        )
        .then((response) {
          //Successful get info from the API
          if (response.statusCode == 200) {
            var data = response.body;
            var dataJson = json.decode(data);
            if(dataJson == null || dataJson.isEmpty){
              status = 'No Data Found';
              myList = [];
            }else{
            myList = dataJson
                .map<Myplaces>((item) => Myplaces.fromMap(item))
                .toList();
            status = '';
            }
            setState(() {});
          }
        }).timeout(
          Duration(seconds: 15),);
    } on TimeoutException{
      status = "Requested Time Out, Please Try Again";
    } catch (e){
      status = 'Error: $e';
    }finally{
      setState(() {});
    }
  }
}
