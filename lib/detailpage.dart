import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:myplaces/myplaces.dart';

class DetailPage extends StatefulWidget {
  final Myplaces? myplaces;

  const DetailPage({super.key, required this.myplaces});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
    late double screenHeight, screenWidth;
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
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: SizedBox(
            width: screenWidth,
            child: Container(
              margin: const EdgeInsets.fromLTRB(15,0,15,0),
              padding: const EdgeInsets.fromLTRB(15,0,15,0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 250,
                        height: 120,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('${widget.myplaces?.name}',style: TextStyle(fontSize: 23,fontWeight: FontWeight.bold,height: 0.9)),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                Icon(Icons.category,color: Colors.blueAccent),
                                Text('${widget.myplaces?.category}',style: TextStyle(fontSize: 19,fontWeight: FontWeight.w500,height: 0.9,color: Colors.blueAccent)),
                              ],
                            ),
                            const SizedBox(height: 7),
                            Row(
                              children: [
                                Icon(Icons.star,color: Colors.yellow,),
                                Text('${widget.myplaces?.rating}',style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold))
                              ],
                            )
                          ],
                        ),
                      ),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.network(
                          '${widget.myplaces?.image_url}',height: 100,width: 100,fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                              return Image.asset(
                                'assets/images/broken_pic.png',
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              );
                            },
                          )
                      ),
                    ],
                  ),
                  Divider(color: Colors.grey,thickness: 1,),
                  const SizedBox(height: 15),
                  Text('About Places',style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold,color: Colors.black87)),
                  const SizedBox(height: 7),
                  Text('${widget.myplaces?.description}',style: TextStyle(fontSize: 18,color: Colors.black54)),
                  const SizedBox(height: 20),
                  Text('Places Detail',style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold,color: Colors.black87)),
                  const SizedBox(height: 5),
                  Column(
                    children: [
                      Row(
                        children: [
                          Icon(Icons.location_on,color: Colors.blueAccent,),
                          SizedBox(width: 5),
                          Text('State: ${widget.myplaces?.state}',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.black87))
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.explore,color: Colors.blueAccent,),
                          SizedBox(width: 5),
                          Text('Latitude: ${widget.myplaces?.latitude}',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.black87))
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.public,color: Colors.blueAccent,),
                          SizedBox(width: 5),
                          Text('Longitude: ${widget.myplaces?.longitude}',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.black87))
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.gps_fixed,color: Colors.blueAccent,),
                          SizedBox(width: 5),
                          GestureDetector(
                            onTap: copyGoogleMapLink,
                            child: Text('Google Map: Click Here To Copy',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.black87))
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Image.network('${widget.myplaces?.image_url}',height: 250,width: double.infinity,fit: BoxFit.fill,
                    errorBuilder: (context, error, stackTrace) {
                              return Image.asset(
                                'assets/images/broken_pic.png',
                                height: 250,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              );
                    },)
                  ),
                  const SizedBox(height: 20),
                  Text('More Information',style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold,color: Colors.black87)),
                  Row(
                    children: [
                      Icon(Icons.phone,color: Colors.blueAccent),
                      SizedBox(width: 5),
                      Text('Contact: ${widget.myplaces?.contact}',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.black87))
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void copyGoogleMapLink() {
    //Reference https://stackoverflow.com/questions/47046637/open-google-maps-app-if-available-with-flutter
    Clipboard.setData(ClipboardData(text: 'https://www.google.com/maps/search/?api=1&query=${widget.myplaces?.latitude},${widget.myplaces?.longitude}'));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Copy successful",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
        duration: Duration(seconds: 1),
        backgroundColor: Colors.green,
    ));
  }
}
