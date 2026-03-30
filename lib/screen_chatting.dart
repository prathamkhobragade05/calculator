import 'package:flutter/material.dart';
// import 'DB/app_database.dart';

class ChattingScreen extends StatefulWidget{
  const ChattingScreen({super.key});

  @override
  ChattingScreenState createState() => ChattingScreenState();


}

class ChattingScreenState extends State<ChattingScreen>{
  // final AppDatabase db = AppDatabase();
  final TextEditingController messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var names=["Pratham", "Khobragade","Pratham", "Khobragade","Pratham", "Khobragade","Pratham", "Khobragade"];
    return Scaffold(
      appBar: header(),
      body:Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            Expanded(child: chats()),
            Padding(
              padding: EdgeInsetsGeometry.fromSTEB(0, 5, 0, 0),
              child: Container(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: messageController,
                          minLines: 1,
                          maxLines: 5,
                          decoration: InputDecoration(
                            hintText: "Type Message",
                            filled: true,
                            fillColor: Colors.grey[200],
                            contentPadding:EdgeInsets.symmetric(
                            horizontal: 10,  // left-right padding
                            vertical: 5,    // top-bottom padding
                          ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ) ,
                      ),
                      IconButton(
                        icon: Icon(Icons.send),
                        onPressed: ()  {
                          final message = messageController.text.trim();

                          print("--------------$message");
                        },
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white, // icon color
                          shape: CircleBorder(),
                        ),
                      ),
                    ],
                  )
              ),
            )

          ],
        ),
      ),
    );
  }

  header(){
    return AppBar(
      toolbarHeight: 70,
      leadingWidth: 30,
      title:Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 23,
            backgroundImage: AssetImage("assets/images/img1.jpg"),
            // networkImage() from internet
          ),
          SizedBox(width: 10,),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("User Name",style: TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 18,

              ),),
              Text("Status",style: TextStyle(
                  fontWeight: FontWeight.normal,
                  fontSize: 16
              ),),
            ],
          )
        ],
      ),
      actions: [
        PopupMenuButton(
          itemBuilder: (context)=> [
            PopupMenuItem(value: "profile", child: Text("Profile")),
          ]
        )
      ],
    );
  }

  chats(){
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index){
      return  Container(
        alignment: Alignment.bottomRight,     //if sender
        // alignment: Alignment.bottomRight,     //if reciver
        child: Text("Pratham$index",style: TextStyle(
            color: Colors.red
        ),),
        );
    });

  }

}
