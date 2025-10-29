import 'package:flutter/material.dart';

void main() {
  runApp(StudentPanelApp());
}

class StudentPanelApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Panel',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Color(0xFF121212),
        cardColor: Color(0xFF1E1E1E),
        primaryColor: Colors.blueAccent,
      ),
      home: StudentPanelScreen(),
    );
  }
}

class StudentPanelScreen extends StatelessWidget {
  const StudentPanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Student Panel"),
        centerTitle: true,
        backgroundColor: Color(0xFF1F1F1F),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),

            // Profile Section
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 55,
                    backgroundImage: AssetImage('assets/student.jpg'),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Abdul Rafay",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  Text(
                    "arzahid@gmail.com",
                    style: TextStyle(color: Colors.grey[400]),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Personal Information
            Card(
              margin: EdgeInsets.all(16),
              color: Color(0xFF1E1E1E),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Personal Information",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Contact", style: TextStyle(color: Colors.grey[400], fontWeight: FontWeight.w600)),
                        Text("+92 300 1234567", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                    SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Age", style: TextStyle(color: Colors.grey[400], fontWeight: FontWeight.w600)),
                        Text("21", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                    SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Department", style: TextStyle(color: Colors.grey[400], fontWeight: FontWeight.w600)),
                        Text("Computer Science", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                    SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Semester", style: TextStyle(color: Colors.grey[400], fontWeight: FontWeight.w600)),
                        Text("5th", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Upcoming Exams
            Card(
              margin: EdgeInsets.all(16),
              color: Color(0xFF1E1E1E),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Upcoming Exams",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                    SizedBox(height: 10),
                    ListTile(
                      leading: Icon(Icons.book_outlined, color: Colors.blueAccent),
                      title: Text("Mathematics", style: TextStyle(color: Colors.white)),
                      trailing: Text("15 Nov 2025", style: TextStyle(color: Colors.grey[400])),
                    ),
                    ListTile(
                      leading: Icon(Icons.book_outlined, color: Colors.blueAccent),
                      title: Text("Physics", style: TextStyle(color: Colors.white)),
                      trailing: Text("18 Nov 2025", style: TextStyle(color: Colors.grey[400])),
                    ),
                    ListTile(
                      leading: Icon(Icons.book_outlined, color: Colors.blueAccent),
                      title: Text("Web Development", style: TextStyle(color: Colors.white)),
                      trailing: Text("22 Nov 2025", style: TextStyle(color: Colors.grey[400])),
                    ),
                  ],
                ),
              ),
            ),

            // Upcoming Classes
            Card(
              margin: EdgeInsets.all(16),
              color: Color(0xFF1E1E1E),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Upcoming Classes",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                    SizedBox(height: 10),
                    ListTile(
                      leading: Icon(Icons.class_outlined, color: Colors.orangeAccent),
                      title: Text("Flutter Development", style: TextStyle(color: Colors.white)),
                      subtitle: Text("Tomorrow - 10:00 AM", style: TextStyle(color: Colors.grey[400])),
                    ),
                    ListTile(
                      leading: Icon(Icons.class_outlined, color: Colors.orangeAccent),
                      title: Text("Database Systems", style: TextStyle(color: Colors.white)),
                      subtitle: Text("1 Nov - 12:00 PM", style: TextStyle(color: Colors.grey[400])),
                    ),
                    ListTile(
                      leading: Icon(Icons.class_outlined, color: Colors.orangeAccent),
                      title: Text("Computer Networks", style: TextStyle(color: Colors.white)),
                      subtitle: Text("2 Nov - 9:00 AM", style: TextStyle(color: Colors.grey[400])),
                    ),
                  ],
                ),
              ),
            ),

            // Books & Courses
            Card(
              margin: EdgeInsets.all(16),
              color: Color(0xFF1E1E1E),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Books & Courses",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                    SizedBox(height: 10),
                    ListTile(
                      leading: Icon(Icons.menu_book_outlined, color: Colors.purpleAccent),
                      title: Text("Flutter for Beginners", style: TextStyle(color: Colors.white)),
                      trailing: Text("Available",
                          style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.w600)),
                    ),
                    ListTile(
                      leading: Icon(Icons.menu_book_outlined, color: Colors.purpleAccent),
                      title: Text("Advanced Database Design", style: TextStyle(color: Colors.white)),
                      trailing: Text("Locked",
                          style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w600)),
                    ),
                    ListTile(
                      leading: Icon(Icons.menu_book_outlined, color: Colors.purpleAccent),
                      title: Text("JavaScript Essentials", style: TextStyle(color: Colors.white)),
                      trailing: Text("Available",
                          style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
