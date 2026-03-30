import 'package:calculator/screen_chatting.dart';
import 'package:flutter/material.dart';


class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});
  @override
  HomeScreenState createState() => HomeScreenState();

}

class HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("LinkUP"),leading:Image.asset("assets/images/logo.png",scale: 10, ),actions: [PopupMenuButton(itemBuilder: (context)=>[PopupMenuItem(value: "profile", child: Text("Profile")),])],),

      body: Padding(
        padding: EdgeInsets.all(10),
        child:Column(
          children: [
            Expanded(
              child: userLayout(),
            ),

          ],
        ),
      )
    );
  }
  userLayout(){
    return ListView.builder(
      itemCount: 13,
      itemBuilder: (context, index){
        return ListTile(
          leading: CircleAvatar(
            radius: 22,
            backgroundImage: AssetImage("assets/images/img1.jpg"),
            // networkImage() from internet
          ),
          title: Text("UserName$index"),
          subtitle: Text("last msg"),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("date"),
              Text("time"),
            ],
          ),
          onTap: (){
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context)=> ChattingScreen())
            );
          },

        );
      }
    );
  }
}
