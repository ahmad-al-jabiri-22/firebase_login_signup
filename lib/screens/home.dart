import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_test/screens/log_in_page.dart';
import 'package:firebase_test/screens/users.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
   Home({super.key});

 String? email = FirebaseAuth.instance.currentUser?.email;


  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        leading: 
          IconButton(onPressed: ()async{

            await FirebaseAuth.instance.signOut();
           Navigator.of(
                        context,
                      ).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => LogInPage()),(route) => false,);
          }, icon: Icon(Icons.arrow_back))
        ,
      ),
      body: Column(
        children: [
          Text(email.toString()),
          ElevatedButton(onPressed: (){
             Navigator.of(
                        context,
                      ).push(MaterialPageRoute(builder: (context) => AllEmailsPage()));
          }, child: Text("user page"))
        ],
      ),
    );
  }
}