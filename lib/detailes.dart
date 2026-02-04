import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:untitled1/home_screen.dart';

class detailes extends StatefulWidget {
  const detailes({super.key});

  @override
  State<detailes> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<detailes> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: AlignmentDirectional.topEnd,
              end: AlignmentDirectional.bottomStart,
              colors: [Color(0xff1253AA), Color(0xff05243E)],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                 Row(
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
              // MaterialPageRoute(builder: (context) => HomeScreen()));
                  },
                  child: Icon(Icons.arrow_back_ios, color: Colors.white),
                ),
                 Text(
                  "Task Details",
                  style: TextStyle(
                    color: Colors.white,
                  
                  ),
                ),
              ],
            ),
            SizedBox(height: 80),


            Row(
              children:[
                Text(
                  "task.title",
                  style: TextStyle(
                    color: Colors.white,
                     fontSize: 15
                    
                  ),
                ),
                SizedBox(width: 8),
                Icon(Icons.edit_note_rounded, color: Colors.white, size: 22),
              ],
            ),

            SizedBox(height: 10),

              Row(
              children:[
                Icon(Icons.calendar_today, color: Colors.white70, size: 12),
                SizedBox(width: 6),
                Text(
                  "..................",
                  style: TextStyle(color: Colors.white70, fontSize: 10),
                ),
                SizedBox(width: 10),
                Icon(Icons.access_time, color: Colors.white70, size:12),
                SizedBox(width: 6),
                Text(
                  "......",
                  style: TextStyle(color: Colors.white70, fontSize: 10),
                ),
              ],
            ),

             SizedBox(height: 25),

                Container(
              height: 1,
              width: double.infinity,
              color: Colors.white24,
            ),

             SizedBox(height: 35),

             Text("task.description",
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                
              ),),
               
               SizedBox(height: 150),
                

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Button(
                  icon: Icons.check_circle,
                  label: "Done",
                  color: Colors.green,
                ),
                Button(
                  icon: Icons.delete,
                  label: "Delete",
                  color: Colors.red,
                ),
                Button(
                  icon: Icons.push_pin,
                  label: "Pin",
                  color: Colors.yellow,
                ),
              ],
            ),

             SizedBox(height: 30),


              ]
            )

 )  )
    ),);
  }
}

 Button({required IconData icon, required String label, required Color color}) {
    return Container(
      width: 85,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Color.fromARGB(232, 7, 45, 77),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(
          color: Colors.white.withOpacity(0.09),
          blurRadius: 12,
          spreadRadius: 5

        )],
         
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 26),
           SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
        ],
      ),
    );
  }
