import 'package:favorite_app/Controllers/favcontoler.dart';
import 'package:favorite_app/Models/favmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserFormPage extends StatelessWidget {
  final UserModel? userModel;
  final UserController controller = Get.find<UserController>();

  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController messageController = TextEditingController();
  final TextEditingController interestController = TextEditingController();

  UserFormPage({super.key, this.userModel}) {
    if (userModel != null) {
      nameController.text = userModel!.name;
      messageController.text = userModel!.message;
      interestController.text = userModel!.interest;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = userModel != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing ? "Edit Your Info" : "Add Your Info",
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: true,
        backgroundColor: Colors.orange.shade400,
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Name
              TextFormField(
                controller: nameController,
                decoration: _buildInputDecoration("Name", Icons.person),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Name is required";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 10),

              // Message
              TextFormField(
                controller: messageController,
                decoration: _buildInputDecoration("Message", Icons.message),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Message is required";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 10),

              // Interest
              TextFormField(
                controller: interestController,
                decoration: _buildInputDecoration("Interest", Icons.favorite),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Interest is required";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Save/Update Button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final name = nameController.text.trim();
                    final message = messageController.text.trim();
                    final interest = interestController.text.trim();

                    if (isEditing) {
                      final updatedUser = UserModel(
                        id: userModel!.id,
                        name: name,
                        message: message,
                        interest: interest,
                      );
                      controller.updateUser(updatedUser);
                    } else {
                      controller.addUser(name, message, interest);
                    }

                    Get.back();
                  } else {
                    Get.snackbar("Error", "Please fill all fields");
                  }
                },
                child: Text(isEditing ? "Update" : "Save"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Input Decoration Helper
  InputDecoration _buildInputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.deepPurple),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.green, width: 2),
      ),
    );
  }
}
