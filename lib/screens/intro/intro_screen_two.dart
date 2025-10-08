import 'package:flutter/material.dart';
import 'package:lilac_machine_test/extensions/navigation_extension.dart';
import 'package:lilac_machine_test/screens/home_screen.dart';

class IntroScreenTwo extends StatelessWidget {
  const IntroScreenTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Fullscreen image
          Positioned.fill(
            child: Image.asset(

              scale: 2.5,
              'assets/one.png',
              fit: BoxFit.fill,
            ),
          ),

           Positioned.fill(
            child: Container(
              height: MediaQuery.of(context).size.height / 3,  
              decoration:   BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.center, 
                  colors: [
                    Color(0xFF9C9F8E),  
                    Color(0xFF9C9F8E).withOpacity(.5)// fades out
                  ],
                  stops: [0.0, 1.0], // fade until halfway up
                ),
              ),
            ),
          ),

          // Example overlay content (optional)
          Align(
            alignment: Alignment.bottomCenter,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text('Because MoviesDeserve More Than Queuese',style: TextStyle(fontWeight: FontWeight.w700,fontSize: 33,color: Color(0xFF2F302E)),),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 50),
                  child:ElevatedButton(onPressed: (){
                    pushToScreen(HomeScreen(), context);
                  }, child: Text("Next")),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
