import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({super.key});

  @override
  Widget build(BuildContext context) {
    return  Card(
      child: Container(height: 150,width: double.infinity,padding: EdgeInsets.all(8),
      margin: EdgeInsets.all(5),
      decoration: BoxDecoration(color: Colors.pink,
      borderRadius:BorderRadius.circular(15)),
      child:Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [Text("Flutter task -1"),
            Row(
              children: [Icon(Icons.alarm_add_outlined,size:55 ,),
                Text("I will do this task",
                style: TextStyle(color: Colors.blueAccent,
                fontSize: 22),),
              ],
            ),
            Text("data")],
          ),Text("ToDo")
        ],
      ) ,
      
      ),
    );
  }
}