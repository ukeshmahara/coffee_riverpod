import 'package:flutter/material.dart';

class StackView extends StatelessWidget {
  const StackView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Stack Bar"),),
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              children: [ 
                Container(
                height: 400,
                width: double.infinity,
                color: Colors.amber,
                child: Text("I'm first"),
              ),
              Positioned(
                top: 1,
                right: 1,
                child: Container(
                  height: 100,
                  width: 100,
                  color: Colors.blue,
                  child: Text("I'm second")
                )
              ),
              Positioned(
                bottom: 0,
                right: 100,
                child: Container(
                  height: 100,
                  width: 100,
                  color: Colors.green,
                  child: Text("I'm third")
                )
              )
              ],
              
            ),
            SizedBox(height: 10,),
            Stack(
              children: [
                Container(
                  height: 400,
                  width: double.infinity,
                  color: Colors.grey.shade300,
                ),
                Positioned.fill(
                  child: Image.network(
                    'https://imgs.search.brave.com/cxK8yYoMfgHkWGAMV5994P1TJD_KjjJr1flcmxioz00/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9pMC53/cC5jb20vcGljanVt/Ym8uY29tL3dwLWNv/bnRlbnQvdXBsb2Fk/cy93b21hbi13aXRo/LXN1bi1nbGFzc2Vz/LWluLWZsb3dlci1m/aWVsZC1zdW1tZXIt/ZnJlZS1waG90by5q/cGc_dz02MDAmcXVh/bGl0eT04MA',
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(child: CircularProgressIndicator());
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(Icons.broken_image, size: 80, color: Colors.red);
                    },
                  ),
                ),

                Positioned(
                  bottom: 10,
                  left: 10,
                  child: Container(
                    padding: EdgeInsets.all(8),
                    color: Colors.black54,
                    child: Text(
                      "SATHI YO TMRO EX",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
      
    );
  }
}