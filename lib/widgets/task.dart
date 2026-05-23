
import 'package:flutter/material.dart';

class Task extends StatelessWidget {
  Task({required this.taskId, required this.taskName, required this.taskTime, required this.taskStatus, required this.taskIcon, required this.IconColor, required this.statusColor});
  final String taskId;
  final String taskName;
  final String taskTime;
  final IconData taskIcon;
  final Color IconColor;
  final String taskStatus;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    //theme settings - for darkmode and lightmode
    final isDark = MediaQuery.platformBrightnessOf(context) == .dark;
    final backgroundColor = isDark ? Colors.black54 : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;


    return Card(
      child:
        Padding(padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(taskId, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.grey)),
                      SizedBox(height: 8),
                      Text(taskName, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: Colors.black87)),
                      SizedBox(height: 12),

                      Row(
                        children: [
                          Icon(Icons.access_time_filled, size: 16, color: Colors.deepPurpleAccent,),
                          SizedBox(width: 6),
                          Text(taskTime, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.deepPurpleAccent))
                        ],
                      )
                    ],
                  )
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: IconColor.withValues(alpha: 0.20),
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Icon(taskIcon, size: 24, color: IconColor,)
                  ),
                  SizedBox(height: 24),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(color: statusColor.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(20)),
                    child: Text(taskStatus, style: TextStyle(color:statusColor,fontSize: 14, fontWeight: FontWeight.bold),),
                  )
                ],
              )
            ],
          ),
        ),
    );
  }
}
