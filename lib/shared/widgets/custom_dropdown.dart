import 'package:flutter/material.dart';

class CustomDropdown extends StatefulWidget {
  final String labelText;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final String? initialValue;
  final String? Function(String?)? validator;

  const CustomDropdown({
    super.key,
    required this.labelText,
    required this.items,
    required this.onChanged,
    this.initialValue,
    this.validator,
  });

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  String? selectedCourse;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Text('Select course', textAlign: TextAlign.left),

          SizedBox(height: 8),

          DropdownButtonFormField(
            isExpanded: true,
            initialValue: widget.initialValue,
            decoration: InputDecoration(
              labelText: widget.labelText,
              border: const OutlineInputBorder(),
            ),
            items: widget.items.map((items) {
              return DropdownMenuItem(
                value: items,
                child: Text(
                  items,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              );
            }).toList(),

            onChanged: widget.onChanged,
            validator: widget.validator,
          ),
        ],
      ),
    );
  }
}
