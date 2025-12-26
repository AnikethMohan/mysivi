import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

typedef OnSave = Function(String name);

class AddUserDialog extends StatelessWidget {
  const AddUserDialog({super.key, required this.onSaved});
  final OnSave onSaved;

  @override
  Widget build(BuildContext context) {
    TextEditingController _controller = TextEditingController();
    return Container(
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,

        children: [
          Text('Add user', style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(controller: _controller),
          SizedBox(height: 10.h),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: () {
                onSaved(_controller.text);
              },
              child: Text('Save'),
            ),
          ),
        ],
      ),
    );
  }
}
