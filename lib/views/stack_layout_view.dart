import 'package:flutter/material.dart';

class StackLayoutView extends StatelessWidget {
  const StackLayoutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Stack Layout Screen")),
      body: Stack(
        children: [
          
          Container(
            height: double.infinity,
            color: Colors.amber,
          ),

          Positioned(
            child: SizedBox(
                height: 400,
                width: 400,
                child: Image.network("https://imgs.search.brave.com/KL3_OExvuF9hugpWhbBPf5fDEvQSxrL7A5gLIXa_b-w/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9pMC53/cC5jb20vcGljanVt/Ym8uY29tL3dwLWNv/bnRlbnQvdXBsb2Fk/cy9taW5pbWFsaXN0/LXBvcnRyYWl0LW9m/LWEtd29tYW4td2l0/aC1nbG93aW5nLWxp/Z2h0LWJlaGluZC1o/ZXItZnJlZS1pbWFn/ZS5qcGVnP3c9NjAw/JnF1YWxpdHk9ODA"),
            )
          )
        ],
      ),
    );
  }
}