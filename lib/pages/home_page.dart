import 'dart:async';

import 'package:flutter/material.dart';
import 'package:habit_tracker/pages/habit_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List habitList = [
    //['habit name, habit started, time spend(sec) , time goal(min) ]
    ['Exercise', false, 0, 1],
    ['Read', false, 0, 2],
    ['Meditation', false, 0, 4],
    ['Exercise', false, 0, 5],
  ];

  // void habitStarted(int index) {
  //   // note what the start time is
  //   var startTime = DateTime.now();
  //
  //   // include the time already elapsed
  //   int elapsedTime = habitList[index][2];
  //
  //
  //   setState(() {
  //     habitList[index][1] = !habitList[index][1];
  //   });
  //    if(habitList[index][1]){
  //      // time spending
  //      Timer.periodic(Duration(seconds: 1), (timer) {
  //        setState(() {
  //          // check when the user has stopped the time
  //          if (habitList[index][1] == false) {
  //            timer.cancel();
  //          }
  //
  //          //calculate the time elapsed by comparing current time and start time
  //          var currentTime = DateTime.now();
  //          habitList[index][2] = elapsedTime + currentTime.second -
  //                  startTime.second +
  //                  60 * (currentTime.minute - startTime.minute) +
  //                  60 * 60 * (currentTime.minute - startTime.minute);
  //        });
  //      });
  //    }
  // }


  void habitStarted(int index) {
     //habit started time in second
      var startTime = DateTime.now();
     //age koto somoy par hoyechilo stoer in collaped
       int elapsedTime = habitList[index][2];
      //toggle for start and stop
    setState(() {
      habitList[index][1] = !habitList[index][1];
    });
      //habit list false hole cancle
    Timer.periodic(Duration(seconds: 1), (timer) {
      if (!habitList[index][1]) {
        timer.cancel();
        return;
      }
      //ager koto second cholechilo
      var different = DateTime.now().difference(startTime);
      // new habitlist e store kora ager sholho
      setState(() {
        habitList[index][2] = elapsedTime + different.inSeconds;
      });
      },
    );

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text(
          'Consistency is the key...',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.black,
      ),
      body: ListView.builder(
        itemCount: habitList.length,
        itemBuilder: (context, index) {
          return Column(
            children: [
              HabitTile(
                habitName: habitList[index][0],
                onTap: () {
                  habitStarted(index);
                },
                onTapSettings: () {},
                timeSpend: habitList[index][2],
                timeGoal: habitList[index][3],
                habitStarted: habitList[index][1],
              ),
            ],
          );
        },
      ),
    );
  }
}
