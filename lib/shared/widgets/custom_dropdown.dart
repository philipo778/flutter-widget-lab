import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomDropdown extends StatefulWidget {
  const CustomDropdown({super.key});

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  @override
  Widget build(BuildContext context) {
    String? selectedCourse;
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Text("Select course"),
          DropdownButtonFormField(
            decoration: const InputDecoration(
              labelText: 'Select Course',
              border: OutlineInputBorder(),
            ),
            items: [
              DropdownMenuItem(
                value: 'Software Engineer',
                child: Text('Software enigeer'),
              ),
              DropdownMenuItem(
                value: 'Computer science',
                child: Text('Computer science'),
              ),
            ],
            onChanged: (value) {
              debugPrint(value);
            },
          ),
        ],
      ),
    );
  }
}
