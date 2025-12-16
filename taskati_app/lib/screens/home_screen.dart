// ignore_for_file: avoid_unnecessary_containers, sized_box_for_whitespace, must_be_immutable, prefer_const_constructors_in_immutables, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:taskati_app/widgets/custom_button.dart';
bool isselected=false;
class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
 
  List<Map<dynamic,dynamic>> dayes=[
  {"month":"oct","day":"sat","date":"15"},
  {"month":"oct","day":"sun","date":"16"},
  {"month":"oct","day":"mon","date":"17"},
   {"month":"oct","day":"tue","date":"18"},
  {"month":"oct","day":"we","date":"19"},
  {"month":"oct","day":"thu","date":"20"},
   {"month":"oct","day":"fri","date":"22"},
  {"month":"oct","day":"sat","date":"23"},
  {"month":"oct","day":"sun","date":"24"},
   {"month":"oct","day":"mo","date":"25"},
  {"month":"oct","day":"tu","date":"26"},
  {"month":"oct","day":"we","date":"27"},];

List<Map> Todo =[
  {"task":"task flutter-1","time":"oct-15-12:45 pm","color":Colors.blue},
   {"task":"task flutter-2","time":"oct-16-12:00 pm","color":Colors.green},
   
    {"task":"task flutter-3","time":"oct-17-02:45 pm","color":Colors.indigo},
     {"task":"task flutter-4","time":"oct-18-04:45 pm","color":Colors.orange},
];













 

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
          Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Text(
                            "Hello,Sayed ",
                            style: TextStyle(color: Colors.blue, fontSize: 24),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Have anice day",
                            style: TextStyle(
                              color: const Color.fromARGB(255, 140, 168, 191),
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                      CircleAvatar(
                        radius: 40,
                        backgroundImage:AssetImage(
                          "assets/images/lion.jpg",
                        ),
                      ),
                    ],
                  ),  
          
          SizedBox(height: 10),
          Row(
            //
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Text(
                            "October 30,2025 ",
                            style: TextStyle(
                              color: const Color.fromARGB(255, 16, 16, 17),
                              fontSize: 24,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Today",
                            style: TextStyle(
                              color: const Color.fromARGB(255, 16, 16, 17),
                              fontSize: 24,
                            ),
                          ),
            
                    ]), CustomButton(
                        clabel: "+AddTask",
                        cwidth: 125,
                        labelfont: 22,
                        cheight: 55,
                        craduis: 15,
                        ontab: () {},
                        ccolor: Colors.indigo,
                        labelcolor: Colors.white,
                      ),
                    ],
                  ),
                  SizedBox(height: 15,),
        
        Container(height:150,width: double.infinity,
                    child: Expanded(
                      child:ListView.separated(
                      scrollDirection:Axis.horizontal ,
                      itemCount: dayes.length,
                      separatorBuilder: (BuildContext context, int index) => 
                      const SizedBox(width: 20,),
                      itemBuilder: (BuildContext context, int index) {
                        return Container( width: 100,
                        decoration: BoxDecoration(
                          color:Colors.indigo,borderRadius: BorderRadius.circular(25)
                        ),
                          child: Column(
                            children: [
                              Text(dayes[index]['month'],style: TextStyle(color:Color.fromARGB(255, 231, 234, 237),fontSize: 28),),
                              SizedBox(height: 5,),
                              Text(dayes[index]['date'],style: TextStyle(color:Color.fromARGB(255, 220, 223, 225),fontSize: 22),),
                             
                               SizedBox(height: 5,),
                              Text(dayes[index]['day'],style: TextStyle(color:Color.fromARGB(255, 205, 209, 212),fontSize: 24),),
                              
                            ],
                          ),
                        );
                        }
                        ),
                    
                    
                        
                    
                      
                    ),
                  ),
                 SizedBox(height: 20,) ,
                   Container(height: 400,
                     child: Expanded(
                        child:ListView.separated(
                        scrollDirection:Axis.vertical ,
                        itemCount:Todo.length,
                        separatorBuilder: (BuildContext context, int index) => 
                        const SizedBox(height: 10,),
                        itemBuilder: (BuildContext context, int index) {
                          return Container(height:150 ,width: double.infinity,
                            decoration: BoxDecoration(color: const Color.fromARGB(255, 184, 3, 181),borderRadius: BorderRadius.circular(25)),
                            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  children: [
                                    Text(Todo[index]["task"],style: TextStyle(color:const Color.fromARGB(255, 223, 226, 227),fontSize: 25),),
                                    SizedBox(height: 10,),
                                    Row(
                                      children: [Icon(Icons.alarm_on_outlined,size: 50,),SizedBox(width: 15,),Divider(
                                        thickness: 2.5,color: Colors.deepPurple,
                                      ),
                                        Text(Todo[index]["time"],style: TextStyle(color:Color.fromARGB(255, 237, 239, 240),fontSize: 20),),
                                      ],
                                    ),
                                    SizedBox(height: 10,),
                                    Text("I will do that task",style: TextStyle(color:Color.fromARGB(255, 225, 229, 232),fontSize: 18),),
                                    
                                  ],
                                ),
                                Text("Todoo", style: TextStyle(color: const Color.fromARGB(255, 39, 30, 1),fontSize:30 ),)
                              ],
                            ),
                          );
                          }
                          ),
                      
                      
                          
                      
                        
                      ),
                   ),
               
        
        
          
            
          ],
        ),
      ),
        
      ),
    );
  }
}