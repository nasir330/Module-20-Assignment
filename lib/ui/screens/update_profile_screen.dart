import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/data/models/user_model.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/providers/auth_provider.dart';
import 'package:task_manager/providers/network_provider.dart';
import 'package:task_manager/ui/controller/auth_controller.dart';
import 'package:task_manager/ui/widgets/photo_picker.dart';
import 'package:task_manager/ui/widgets/screens_background.dart';
import 'package:task_manager/ui/widgets/snack_bar.dart';
import 'package:task_manager/ui/widgets/task_manager_app_bar.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final ImagePicker _imagePicker = ImagePicker();
  XFile? _selectedImage;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //UserModel user = AuthController.userModel!;
    final authProvider = context.read<AuthProvider>();
    final user = authProvider.userModel!;
    _emailController.text = user.email;
    _firstNameController.text = user.firstName;
    _lastNameController.text = user.lastName;
    _mobileController.text = user.mobile;

  }

  Future<void> _pickImage () async {
    final XFile? image = await _imagePicker.pickImage(source: ImageSource.camera);
    if(image != null){
      _selectedImage = image;
      setState(() {

      });
    }
  }

  Future<void> _updateProfile() async {
    final networkProvider = context.read<NetworkProvider>();
    final authProvider = context.read<AuthProvider>();

    final updatedUser = await networkProvider.updateProfile(
      email: _emailController.text,
      firstName: _firstNameController.text,
      lastName: _lastNameController.text,
      mobile: _mobileController.text,
      password: _passwordController.text,
      photo: _selectedImage,
    );

    if (!mounted) return;

    if (updatedUser != null) {
      await authProvider.updateUserData(updatedUser);
      showSnackBarMessage(context, 'Profile updated successfully!');
    } else {
      showSnackBarMessage(
        context,
        networkProvider.errorMessage ?? 'Update failed',
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TaskManagerAppBar(),
      body: ScreensBackground(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 50),
                Text(
                  'Update Profile',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 10,),
               PhotoPicker(onTap: _pickImage, selectedPhoto: _selectedImage,),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(hintText: 'Email'),
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return 'please enter your email';
                    }
                    final emailRegExp = RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                    );
                    if (!emailRegExp.hasMatch(value)) {
                      return 'please enter valid email';
                    }
                    return null;
                  },

                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _firstNameController,
                  decoration: InputDecoration(hintText: 'First name'),
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return 'please enter your first name';
                    }
                    if (value.trim().length < 2) {
                      return 'more than 2 char. required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                    controller: _lastNameController,
                    decoration: InputDecoration(hintText: 'Last name'),
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return 'please enter your last name';
                    }
                    if (value.trim().length < 2) {
                      return 'more than 2 char. required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _mobileController,
                  decoration: InputDecoration(hintText: 'Mobile number'),
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return 'please enter mobile number';
                    }
                    if (value.trim().length != 11) {
                      return 'please enter valid mobile number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _passwordController,
                    decoration: InputDecoration(hintText: 'Password'),
                  validator: (String? value) {
                    if ((value != null &&  value.isNotEmpty) && value.length < 6) {
                      return 'please enter password';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _updateProfile();
                      }
                    },
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.arrow_forward_ios,
                        size: 18,
                        color: Colors.green,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

}

