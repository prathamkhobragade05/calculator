import 'package:calculator/screen_login.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget{
  @override
  RegisterScreenState createState() => RegisterScreenState();

}

class RegisterScreenState extends State<RegisterScreen>{
  bool isPassHidden=true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title:Text("Register")),
        body:
          Padding(
            padding: const EdgeInsets.all(20),
            child:Center(
              child: SingleChildScrollView(
                child: Form(
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: "Email",
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color:Colors.black12,
                                  width: 2
                              )
                          ),
                          prefixIcon: Icon(Icons.email),
                        ),
                      ),
                      SizedBox(height: 30),

                      TextFormField(
                        decoration: InputDecoration(
                          labelText: "Full Name",
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color:Colors.black12,
                                  width: 2
                              )
                          ),
                          prefixIcon: Icon(Icons.email),
                        ),
                      ),
                      SizedBox(height: 30),

                      TextFormField(
                        decoration: InputDecoration(
                            labelText: "Password",
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                    color:Colors.black12,
                                    width: 2
                                )
                            ),
                            prefixIcon: Icon(Icons.lock)
                        ),
                      ),
                      SizedBox(height: 40),

                      TextFormField(
                        obscureText: isPassHidden,
                        // obscuringCharacter: "*",
                        decoration: InputDecoration(
                            labelText: "Repeat Password",
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                    color:Colors.black12,
                                    width: 2
                                )
                            ),
                            prefixIcon: Icon(Icons.lock)
                        ),
                      ),
                      SizedBox(height: 30),

                      SizedBox(
                        width: double.infinity,
                        // width: double.infinity,
                        child: ElevatedButton(
                          onPressed: (){
                            login();
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                              shape:RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)
                              )
                          ),
                          child: Text("Login",style: TextStyle(
                          ),),
                        ),
                      ),
                      SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Already have an account?"),
                          TextButton(
                              onPressed: (){
                                Navigator.pop(
                                    context, MaterialPageRoute(builder: (context)=>LoginScreen())
                                );
                              },
                              child: Text("Login")),
                        ],
                      ),
                    ],
                  ),
                ),
              ) ,
            )
          ),
    );
  }
  login(){
    print("login......");
  }

}