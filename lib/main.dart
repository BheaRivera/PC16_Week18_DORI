
import 'package:flutter/material.dart';

// Starting point of the application.
void main() {
  runApp(const MyApp());
}

// Main application widget.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Registration',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const RegistrationScreen(),
    );
  }
}

// First screen: Student Registration Form.
class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() =>
      _RegistrationScreenState();
}

class _RegistrationScreenState
    extends State<RegistrationScreen> {

  // Controllers collect the user's input.
  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController courseController =
      TextEditingController();

  // Checks the input before submitting the form.
  void submitForm() {
    String name = nameController.text.trim();
    String course = courseController.text.trim();

    // Display an error if any required field is empty.
    if (name.isEmpty || course.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete all fields.'),
        ),
      );
      return;
    }

    // Navigate to the second screen and pass the information.
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => InformationScreen(
          studentName: name,
          studentCourse: course,
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Release controllers when the screen is removed.
    nameController.dispose();
    courseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Registration'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Application heading.
            const Text(
              'Registration Form',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Student Name input field.
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Student Name',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // Course input field.
            TextField(
              controller: courseController,
              decoration: const InputDecoration(
                labelText: 'Course',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // Submit button calls the validation function.
            ElevatedButton(
              onPressed: submitForm,
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}

// Second screen: Displays the submitted information.
class InformationScreen extends StatelessWidget {
  final String studentName;
  final String studentCourse;

  // Receives the information from the first screen.
  const InformationScreen({
    super.key,
    required this.studentName,
    required this.studentCourse,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Submitted Information'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Displays the submitted student name.
            Text(
              'Student Name: $studentName',
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 15),

            // Displays the submitted course.
            Text(
              'Course: $studentCourse',
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 25),

            // Returns to the previous screen.
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Back'),
            ),
          ],
        ),
      ),
    );
  }
}