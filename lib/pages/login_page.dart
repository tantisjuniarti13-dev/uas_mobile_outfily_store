import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home_page.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});


  @override
  State<LoginPage> createState() => _LoginPageState();

}



class _LoginPageState extends State<LoginPage> {


  final emailController = TextEditingController();
  final passwordController = TextEditingController();


  bool hidePassword = true;
  bool rememberMe = true;


  String? emailError;
  String? passwordError;



  @override
  void initState() {
    super.initState();
    loadEmail();
  }



  // mengambil email yang pernah disimpan

  void loadEmail() async {

    final prefs = await SharedPreferences.getInstance();

    String? savedEmail = prefs.getString("email");


    if(savedEmail != null){

      emailController.text = savedEmail;

    }

  }




  void login() async {


    setState(() {

      emailError = null;
      passwordError = null;

    });



    String email = emailController.text.trim();
    String password = passwordController.text.trim();



    if(email.isEmpty){

      setState(() {

        emailError = "Email tidak boleh kosong";

      });

      return;

    }



    if(!email.contains("@") || !email.contains(".")){


      setState(() {

        emailError = "Email tidak valid";

      });


      return;

    }




    if(password.isEmpty){


      setState(() {

        passwordError = "Password tidak boleh kosong";

      });


      return;

    }




    if(password.length < 6){


      setState(() {

        passwordError = "Password minimal 6 karakter";

      });


      return;

    }



    // simpan email

    if(rememberMe){

      final prefs = await SharedPreferences.getInstance();

      await prefs.setString(
        "email",
        email,
      );

    }




    Navigator.pushReplacement(

      context,

      MaterialPageRoute(

        builder: (context) => const HomePageV2(),

      ),

    );


  }







  @override
  Widget build(BuildContext context){


    return Scaffold(


      backgroundColor: Colors.white,



      body: Center(


        child: SingleChildScrollView(


          child: Container(


            width: 400,


            padding: const EdgeInsets.all(25),



            child: Column(


              children: [



                const Icon(

                  Icons.checkroom,

                  size: 90,

                  color: Colors.pink,

                ),




                const SizedBox(height:20),



                const Text(

                  "Outfily Store",

                  style: TextStyle(

                    fontSize:30,

                    fontWeight:FontWeight.bold,

                  ),

                ),



                const SizedBox(height:10),



                const Text(

                  "Login untuk melanjutkan",

                  style:TextStyle(

                    color:Colors.grey,

                  ),

                ),




                const SizedBox(height:40),





                TextField(


                  controller:emailController,


                  decoration:InputDecoration(


                    labelText:"Email",


                    prefixIcon:const Icon(Icons.email),


                    errorText:emailError,


                    border:OutlineInputBorder(

                      borderRadius:BorderRadius.circular(15),

                    ),

                  ),

                ),





                const SizedBox(height:20),






                TextField(


                  controller:passwordController,


                  obscureText:hidePassword,


                  decoration:InputDecoration(


                    labelText:"Password",


                    prefixIcon:const Icon(Icons.lock),



                    suffixIcon:IconButton(

                      icon:Icon(

                        hidePassword

                        ? Icons.visibility_off

                        : Icons.visibility,

                      ),



                      onPressed:(){

                        setState((){

                          hidePassword=!hidePassword;

                        });

                      },

                    ),



                    errorText:passwordError,


                    border:OutlineInputBorder(

                      borderRadius:BorderRadius.circular(15),

                    ),

                  ),

                ),




                CheckboxListTile(


                  value:rememberMe,


                  title:const Text(
                    "Ingat Email",
                  ),


                  onChanged:(value){


                    setState((){


                      rememberMe=value!;


                    });


                  },


                ),




                const SizedBox(height:20),




                SizedBox(


                  width:double.infinity,


                  height:55,



                  child:ElevatedButton(



                    style:ElevatedButton.styleFrom(

                      backgroundColor:Colors.pink,

                      shape:RoundedRectangleBorder(

                        borderRadius:BorderRadius.circular(15),

                      ),

                    ),



                    onPressed:login,



                    child:const Text(

                      "LOGIN",

                      style:TextStyle(

                        color:Colors.white,

                        fontSize:18,

                      ),

                    ),


                  ),

                ),



              ],

            ),


          ),


        ),


      ),


    );


  }


}