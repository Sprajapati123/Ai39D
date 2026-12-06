import 'package:ai39d/model/user_model.dart';
import 'package:ai39d/viewmodel/user_view_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class RegistrationScreen extends StatefulWidget {
  String name;

  RegistrationScreen({super.key, required this.name});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  TextEditingController fNameController = TextEditingController();
  TextEditingController lNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool visibility = true;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<UserViewModel>();
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Center(child: Text("Register")),
          SizedBox(height: 100),

          // Text("Email"),
          SizedBox(height: 10),

          Text(widget.name),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: fNameController,
                  decoration: InputDecoration(
                    hint: Text("first name"),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        width: 1,
                        color: Colors.transparent,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(width: 1, color: Colors.blue),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade200,
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: TextFormField(
                  controller: lNameController,
                  decoration: InputDecoration(
                    hint: Text("last name"),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        width: 1,
                        color: Colors.transparent,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(width: 1, color: Colors.blue),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade200,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 10),
          TextFormField(
            controller: emailController,
            decoration: InputDecoration(
              hint: Text("abc@gmail.com"),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(width: 1, color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(width: 1, color: Colors.blue),
              ),
              filled: true,
              fillColor: Colors.grey.shade200,
            ),
          ),
          SizedBox(height: 20),
          TextFormField(
            controller: passwordController,
            obscureText: visibility,
            decoration: InputDecoration(
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    visibility = !visibility;
                  });
                },
                icon: Icon(
                  visibility == true ? Icons.visibility_off : Icons.visibility,
                ),
              ),
              hint: Text("*******"),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(width: 1, color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(width: 1, color: Colors.blue),
              ),
              filled: true,
              fillColor: Colors.grey.shade200,
            ),
          ),

          vm.loading == true? CircularProgressIndicator() :
          SizedBox(
            height: 50,
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                final success = await vm.register(
                  emailController.text,
                  passwordController.text,
                );
                if (success) {
                  final model = UserModel(
                    id: vm.userId ?? "",
                    fname: fNameController.text,
                    lname: lNameController.text,
                    email: emailController.text,
                  );
                  final res = await vm.addUser(vm.userId ?? "", model);
                  if (res) {
                    Navigator.pop(context);
                    Fluttertoast.showToast(msg:"Registration succesful");
                  } else {
                    Fluttertoast.showToast(msg: vm.error.toString());
                  }
                } else {
                  Fluttertoast.showToast(msg: vm.error.toString());
                }
              },
              child: Text("Register"),
            ),
          ),

          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Already have an account? Sign In"),
          ),
        ],
      ),
    );
  }
}
