import 'package:calculator/screen_home.dart';
import 'package:calculator/screen_register.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget{
  @override
  LoginScreenState createState() => LoginScreenState();

}

class LoginScreenState extends State<LoginScreen>{
  bool _isPassHidden=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:Text("Login")),
      body:Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              child:Column(
                // mainAxisSize: MainAxisSize.min,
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
                    obscureText: _isPassHidden,
                    decoration: InputDecoration(
                        labelText: "Password",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                                color:Colors.black12,
                                width: 2
                            )
                        ),
                        prefixIcon: Icon(Icons.lock),
                        suffixIcon: IconButton(
                          onPressed: (){
                            _isPassHidden= !_isPassHidden;
                            print("$_isPassHidden");
                            setState(() {

                            });
                          },
                          icon: Icon(_isPassHidden ? Icons.visibility_off:Icons.visibility,),

                        )
                    ),
                  ),
                  SizedBox(height: 40),

//------login button
                  SizedBox(
                    width: double.infinity,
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
                        // color: Colors.red,
                      ),),
                    ),
                  ),
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don't have an account?"),
                      TextButton(
                          onPressed: (){
                            Navigator.push(
                                context, MaterialPageRoute(builder: (context)=>RegisterScreen())
                            );
                          },
                          child: Text("Register")),
                    ],
                  ),
                ],
              ) ,
            ),
          ),
        )
      ),
    );
  }
  login(){
    print("login......");
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen()),
          (route) => false,
    );
  }
}