import 'package:flutter/material.dart';
import 'package:snackbar/views/bottoms_screens/dashboard_screen.dart';
import 'package:snackbar/views/stack_layout_view.dart';
import 'package:snackbar/views/stack_view.dart';
import 'package:snackbar/views/student_card_view.dart';
import 'package:snackbar/views/student_details_view.dart';
import 'package:snackbar/views/student_grid_view.dart';
import 'package:snackbar/views/students_output_list_view.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      routes: {
        "/": (context) => StudentDetailsView(),
        '/output': (context) => StudentOutputListView(),
        "/card" :(context) => StudentCardView(),
        "/grid" :(context)=> StudentGridView(),
        "/stack" :(context)=> StackView(),
        "/stackLayout" :(context)=> StackLayoutView(),
        "/dashboard" :(context)=> DashbaordScreen(),
        
        
        
      },
        // home: StudentDetailsView(),
    );
  }
}
