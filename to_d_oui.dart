import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ToDOui extends StatefulWidget {
  const ToDOui({super.key});

  @override
  State<ToDOui> createState() => _ToDOuiState();
}

class _ToDOuiState extends State<ToDOui> {

  List mylist=[
    Color.fromRGBO(250, 232, 232, 1),
    Color.fromRGBO(232, 237, 250, 1),
    Color.fromRGBO(250, 249, 232, 1),

  ];

void popup(){
  showModalBottomSheet(
    context: context, builder: (context){
      return Container(
        height: 500,
        width: MediaQuery.of(context).size.width,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Text("Create To-Do",style: GoogleFonts.quicksand(fontWeight: FontWeight.w600,fontSize: 22))],
            )
          ],
        )


      );

  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      backgroundColor: Color.fromRGBO(2, 167, 177, 1),
      title: Text("To-do List",style: GoogleFonts.quicksand(fontWeight: FontWeight.w700,color: Colors.white),),

      ),
      body: ListView.builder(
        itemCount: 4,
        itemBuilder:(context, index){
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 16,horizontal: 8),
          child: Container(
            
            
            decoration: BoxDecoration(
              color: mylist[index%mylist.length],
              borderRadius: BorderRadius.circular(20)
            ),
            child: Column(
              children: [
                Row(children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 50,
                          width: 50,
                          child: Image.network('https://play-lh.googleusercontent.com/_g_l3s3AQuNZK6Pn1Pz7gdG0eoQcFbDW4faJSlZLt5gekIhx2cGv3k6B2wnl9gCsaA'),
                        ),
                      )
                    ],
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Lorem Ipsum is simply setting industry. " , style: GoogleFonts.quicksand(fontWeight: FontWeight.w600,fontSize: 15),),
                          SizedBox(height: 4,),
                          Text("Simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s",style: GoogleFonts.quicksand(fontWeight: FontWeight.w500,fontSize: 12))
                        ],
                      ),
                    ),
                  )
                ],),
                SizedBox(height: 5,),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(children: [Text("10 July 2023" ,style:GoogleFonts.quicksand(fontWeight: FontWeight.w500 ,fontSize: 10))]),
                      Row(children: [
                        Icon(Icons.edit),
                        Icon(Icons.delete)
                      ],)
                  
                    ],
                  ),
                )
              ],
            ),
          ),
          
        );
      }
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          popup();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}