import 'dart:math';

import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class HabitTile extends StatelessWidget {
  final String habitName;
  final VoidCallback onTap;
  final VoidCallback onTapSettings;
  final int timeSpend;
  final int timeGoal;
  final bool habitStarted;
  const HabitTile({
    super.key,
    required this.habitName,
    required this.onTap,
    required this.onTapSettings,
    required this.timeSpend,
    required this.timeGoal,
    required this.habitStarted,
  });
  
  //convert seconds into min:sec --> e.g. 62 seconds
  String formatToMinSec(int totalSeconds) {
    int minutes = totalSeconds ~/ 60;   // integer division
    int seconds = totalSeconds % 60;

    String minStr = minutes.toString();
    String secStr = seconds.toString().padLeft(2, '0');

    if(secStr.length ==1){
      secStr= '0$secStr';
    }
    return '$minStr:$secStr';
  }



  // calculate progress percentage
  double percentCompleted(){
    return timeSpend / (timeGoal *60);
  }


  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      margin: EdgeInsets.only(left: 15, right: 15, top: 15),
      padding: EdgeInsets.all(15),
      child: Row(
        children: [
          GestureDetector(
            onTap: onTap,
            child: SizedBox(
              height: 60,
              width: 60,
              child: Stack(
                children: [
                  CircularPercentIndicator(
                      radius: 30,
                      percent: percentCompleted(),
                      progressColor: percentCompleted() > 0.5
                        ? (percentCompleted() > 0.70 ? Colors.orange : Colors.green) : Colors.red,
                  ),
                  Center(child:habitStarted ? Icon(Icons.pause): Icon(Icons.play_arrow),),
                ],
              ),
            ),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(habitName,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 22),),
              Text(
               '${formatToMinSec(timeSpend)}/$timeGoal=${(percentCompleted()*100).toStringAsFixed(0)}%',
                style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16),
              ),
            ],
          ),
          Spacer(),
          GestureDetector(
              onTap: onTapSettings,
              child: Icon(Icons.settings)),
        ],
      ),
    );
  }
}

