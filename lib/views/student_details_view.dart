import 'package:flutter/material.dart';
import 'package:snackbar/core/common/student_listview.dart';
import 'package:snackbar/core/snackbar/mysnackbar.dart';
import 'package:snackbar/models/students_model.dart';

class StudentDetailsView extends StatefulWidget {
  const StudentDetailsView({super.key});

  @override
  State<StudentDetailsView> createState() => _StudentDetailsViewState();
}

class _StudentDetailsViewState extends State<StudentDetailsView> {
  final _gap = SizedBox(height: 10);
  final items = [
    DropdownMenuItem(value: "Kathmandu", child: Text("Kathmandu")),
    DropdownMenuItem(value: "Pokhara", child: Text("Pokhara")),
    DropdownMenuItem(value: "Mahendranagar", child: Text("Mahendranagar")),
    DropdownMenuItem(value: " Dhangadi", child: Text("Dhangadi")),
    DropdownMenuItem(value: "Nepalgunj", child: Text("Nepalgunj")),
  ];

  List<StudentsModel> lstStudents = [];

  final _fnameController = TextEditingController();
  final _lnameController = TextEditingController();
  // final _selectedCityController = TextEditingController();

  String? selectedCity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student details"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextFormField(
              controller: _fnameController,
              decoration: InputDecoration(
                labelText: "Enter First Name", //hint text or level text
                border: OutlineInputBorder(),
              ),
            ),
            _gap,
            TextFormField(
              controller: _lnameController,
              decoration: InputDecoration(
                hintText: "Enter Last Name", //hint text or level text
                border: OutlineInputBorder(),
              ),
            ),
            _gap,
            DropdownButtonFormField(
              // icon: Icon(Icons.),
              items: items,
              onChanged: (value) {
                setState(() {
                  selectedCity = value;
                });
              },
              decoration: InputDecoration(
                hintText: "Select Cities",
                border: OutlineInputBorder(),
              ),
            ),
            _gap,
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  showMySnackBar(
                    context: context,
                    message: "Student is added Successfully",
                    color: Colors.green,
                  );
                  StudentsModel student = StudentsModel(
                    fname: _fnameController.text.trim(),
                    lname: _lnameController.text.trim(),
                    cities: selectedCity!,
                  );
                  setState(() {
                    lstStudents.add(student);
                  });
                  // // lstStudents.add(student);
                  // debugPrint(
                  //   lstStudents.length.toString(),
                  // ); // It shows the student is successfully added
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),

                  ),
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  minimumSize: Size(double.infinity, 50), 
                ),
                child: Text("Add Student", style: TextStyle(fontSize: 16),),
              ),
            ),
            _gap,
            //Use this methode to arrange buttons or
             Wrap(
              spacing: 8,   // horizontal gap
              runSpacing: 8,
               // vertical gap
              children: [
                SizedBox(
                  width: (MediaQuery.of(context).size.width / 2) - 12,
                  child: TextButton(
                    onPressed: () async {
                      await Navigator.pushNamed(context, "/output", arguments: lstStudents);
                      setState(() {});
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.green.shade100,
                      foregroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(color: Colors.green, width: 1.5), // border
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    child: Text("View Student"),
                  ),
                ),
                SizedBox(
                  width: (MediaQuery.of(context).size.width / 2) - 12,
                  child: TextButton(
                    onPressed: () async {
                      await Navigator.pushNamed(context, "/card", arguments: lstStudents);
                      setState(() {});
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.green.shade100,
                      foregroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(color: Colors.green, width: 1.5), // border
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    child: Text("Card View"),
                  ),
                ),
                SizedBox(
                  width: (MediaQuery.of(context).size.width / 2) - 12,
                  child: TextButton.icon(//===========================================================CHANGE IS HERE
                    onPressed: () async {
                      await Navigator.pushNamed(context, "/grid", arguments: lstStudents);
                      setState(() {});
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.green.shade100,
                      foregroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(color: Colors.green, width: 1.5), // border
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    icon: Icon(Icons.grid_view),
                    label: Text("Grid View"),//ALSO IN HERE=========================================================
                  ),
                ),
                SizedBox(
                  width: (MediaQuery.of(context).size.width / 2) - 12,
                  child: TextButton(
                    onPressed: () async {
                      await Navigator.pushNamed(context, "/stack", arguments: lstStudents);
                      setState(() {});
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.green.shade100,
                      foregroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(color: Colors.green, width: 1.5), // border
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    child: Text("Stack View"),
                  ),
                ),
                SizedBox(
                  width: (MediaQuery.of(context).size.width / 2) - 12,
                  child: TextButton(
                    onPressed: () async {
                      await Navigator.pushNamed(context, "/stackLayout", arguments: lstStudents);
                      setState(() {});
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.green.shade100,
                      foregroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(color: Colors.green, width: 1.5), // border
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    child: Text("Stack Layout"),
                  ),
                ),
                SizedBox(
                  width: (MediaQuery.of(context).size.width / 2) - 12,
                  child: TextButton(
                    onPressed: () async {
                      await Navigator.pushNamed(context, "/dashboard", arguments: lstStudents);
                      setState(() {});
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.green.shade100,
                      foregroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(color: Colors.green, width: 1.5), // border
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    child: Text("Dashboard View"),
                  ),
                ),
              ],
            ),
            //Or use this methode
            // SizedBox(
            //   width: double.infinity,
            //   child: TextButton(
            //     onPressed: () async {
                  
            //       await Navigator.pushNamed(//this await is used to rebuilt the state when come back
            //         context,
            //         "/output",
            //         arguments: lstStudents,
            //       );
            //       setState(() {
                    
            //       });
            //     },
            //     child: Text("View Student"),
            //   ),
            // ),
            // _gap,
            // SizedBox(
            //   width: double.infinity,
            //   child: TextButton(
            //     onPressed: () async {
                  
            //       await Navigator.pushNamed(//this await is used to rebuilt the state when come back
            //         context,
            //         "/card",
            //         arguments: lstStudents,
            //       );
            //       setState(() {
                    
            //       });
            //     },
            //     child: Text("card View"),
            //   ),
            // ),
            // _gap,
            // SizedBox(
            //   width: double.infinity,
            //   child: TextButton(
            //     onPressed: () async {
                  
            //       await Navigator.pushNamed(//this await is used to rebuilt the state when come back
            //         context,
            //         "/grid",
            //         arguments: lstStudents,
            //       );
            //       setState(() {
                    
            //       });
            //     },
            //     child: Text("Grid View"),
            //   ),
            // ),
            //  _gap,
            // SizedBox(
            //   width: double.infinity,
            //   child: TextButton(
            //     onPressed: () async {
                  
            //       await Navigator.pushNamed(//this await is used to rebuilt the state when come back
            //         context,
            //         "/stack",
            //         arguments: lstStudents,
            //       );
            //       setState(() {
                    
            //       });
            //     },
            //     child: Text("Stack View"),
            //   ),
            // ),

            //  _gap,
            // SizedBox(
            //   width: double.infinity,
            //   child: TextButton(
            //     onPressed: () async {
                  
            //       await Navigator.pushNamed(//this await is used to rebuilt the state when come back
            //         context,
            //         "/stackLayout",
            //         arguments: lstStudents,
            //       );
            //       setState(() {
                    
            //       });
            //     },
            //     child: Text("Stack View"),
            //   ),
            // ),

            //  _gap,
            // SizedBox(
            //   width: double.infinity,
            //   child: TextButton(
            //     onPressed: () async {
                  
            //       await Navigator.pushNamed(//this await is used to rebuilt the state when come back
            //         context,
            //         "/dashboard",
            //         arguments: lstStudents,
            //       );
            //       setState(() {
                    
            //       });
            //     },
            //     child: Text("Dashboard View"),
            //   ),
            // ),

            //Display the student in list view
            lstStudents.isEmpty
                ? Text("No Data")
                // : Text("Data Xha")
                : StudentListView(
                    lstStudents: lstStudents,
                    onDelete: (int index) {
                      setState(() {
                        lstStudents.removeAt(index);
                      });
                    },
                  ),
          ],
        ),
      ),
    );
  }
}
