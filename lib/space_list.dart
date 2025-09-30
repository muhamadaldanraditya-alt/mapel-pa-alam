import 'package:flutter/material.dart';

class SpaceList extends StatelessWidget {
  const SpaceList({super.key});



  @override
  Widget build(BuildContext context) { 
     
     int itemCount = 20;


    return Scaffold(
      appBar : AppBar(
        title: Text(
          'List duck',
          style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: LayoutBuilder( //<=tinggi maksimum parent(Induk)
        builder: (context, constraints){
          return SingleChildScrollView( //<=agar bisa di scroll
          child: ConstrainedBox(
            //agar height sesuai tinggi parent/induk
            constraints: BoxConstraints( minHeight: constraints.maxHeight),
            child: Column(
              mainAxisAlignment:MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: List.generate(
                itemCount, (index) => Card(
                  color: const Color.fromARGB(255, 55, 135, 255),
                  margin: EdgeInsets.all(16),
                  child: SizedBox(
                    height: 100,
                    child:Center(
                    child: Text(
                      'Item $index',
                      style: TextStyle(color:const Color.fromARGB(255, 0, 0, 0)),
                    ),
                    ),
                  ),
                )
              ),
            ),
            ),
          );
        }
      ),
    );
  }
}