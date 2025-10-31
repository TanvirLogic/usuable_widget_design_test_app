import 'package:flutter/material.dart';
import 'package:usuable_widget_design_test_app/widgets/text_form_field_customized/my_text_form_fields.dart';

class TestWidget extends StatefulWidget {
  const TestWidget({super.key});

  @override
  State<TestWidget> createState() => _TestWidgetState();
}

class _TestWidgetState extends State<TestWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('This is my test app')),
      drawer: Drawer(),
      body: Column(
        children: [
          MyTextFormFields.myTextFormFields1(),
          SizedBox(height: 10),
          MyTextFormFields.myTextFormFields2(),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: MyTextFormFields.myTextFormFields3(),
          ),
        ],
      ),
    );
  }
}
