import 'package:color_container/clr_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Color Change", style: TextStyle(color: Colors.white)),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.yellow, Colors.amber, Colors.orange, Colors.red],
            ),
          ),
        ),
      ),

      body: Center(
        child: Consumer<ColorController>(
          builder: (context, value, child) => SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 25,),
                Container(
                  height: 150,
                  width: 150,
                  decoration: BoxDecoration(color: value.selectedColor),
                ),
                SizedBox(height: 10),
                GestureDetector(
                  onTap: () => value.changeColor(Colors.yellow),
                  child: Container(color: Colors.yellow, height: 100, width: 100),
                ),
                SizedBox(height: 10),
                GestureDetector(
                  onTap: () => value.changeColor(Colors.amber),
                  child: Container(color: Colors.amber, height: 100, width: 100),
                ),
                SizedBox(height: 10),
                GestureDetector(
                  onTap: () => value.changeColor(Colors.orange),
                  child: Container(height: 100, width: 100, color: Colors.orange),
                ),
                SizedBox(height: 10),
                GestureDetector(
                  onTap: () => value.changeColor(Colors.red),
                  child: Container(color: Colors.red, height: 100, width: 100),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
