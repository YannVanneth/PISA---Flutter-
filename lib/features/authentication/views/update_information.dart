
import 'package:flutter/material.dart';
import 'package:pisa/widgets/main_button.dart';
import 'package:pisa/widgets/pisa_image_picker.dart';
import 'package:pisa/widgets/pisa_text_field.dart';

class UpdateInformation extends StatefulWidget {
  const UpdateInformation({super.key});

  @override
  State<UpdateInformation> createState() => _UpdateInformationState();
}

class _UpdateInformationState extends State<UpdateInformation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Change Information"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          spacing: 10,
          children: [
            PisaImagePicker(),
            const PisaTextField(
              icon: Icons.person,
              labelText: "First Name",
            ),
            const PisaTextField(
              icon: Icons.person,
              labelText: "Last Name",
            ),
            const PisaTextField(
              icon: Icons.lock,
              labelText: "Password",
              isSecret: true,
            ),
            const Spacer(),
            MainButton(
              text: "Update",
              onPressed: () {
                // Add your update logic here
              },
            ),
            const SizedBox(height: 34),
          ],
        ),
      ),
    );
  }
}
