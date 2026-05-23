
import 'package:flutter/material.dart';

class Task extends StatelessWidget {
  Task({required this.taskId, required this.taskName, required this.taskTime, required this.taskStatus, required this.taskIcon, required this.iconColor, required this.statusColor});
  final String taskId;
  final String taskName;
  final String taskTime;
  final IconData taskIcon;
  final Color iconColor;
  final String taskStatus;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.0)),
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
                      Text(taskId, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black38)),
                      SizedBox(height: 8),
                      Text(taskName, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black87)),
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
                      color: iconColor.withValues(alpha: 0.20),
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Icon(taskIcon, size: 24, color: iconColor,)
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
