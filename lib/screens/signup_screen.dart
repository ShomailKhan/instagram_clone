 import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:instagram_clone/utils/colors.dart';
import 'package:instagram_clone/widgets/textfields.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();
  final TextEditingController userNameCtrl = TextEditingController();
  final TextEditingController bioCtrl = TextEditingController();

  @override
  void dispose() {
    emailCtrl.dispose();
    passwordCtrl.dispose();
    userNameCtrl.dispose();
    bioCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  'assets/svg/svg1.svg',
                  color: primaryColor,
                  height: 64,
                ),
                SizedBox(height: 34),
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 54,
                      backgroundImage: AssetImage('assets/images/image1.jpg'),
                    ),
                    Positioned(left: 80, top: 80,child: Icon(Icons.add_a_photo, size: 25,))
                  ],
                ),
                SizedBox(height: 64),
                TextfieldsLayout(
                  ctrl: userNameCtrl,
                  hintText: 'enter your username',
                  textInputType: TextInputType.name,
                ),
                SizedBox(height: 24),
                TextfieldsLayout(
                  ctrl: emailCtrl,
                  hintText: 'enter your email',
                  textInputType: TextInputType.emailAddress,
                ),
                SizedBox(height: 24),
                TextfieldsLayout(
                  ctrl: passwordCtrl,
                  hintText: 'enter your password',
                  textInputType: TextInputType.text,
                  isPass: true,
                ),
                SizedBox(height: 24),
                TextfieldsLayout(
                  ctrl: bioCtrl,
                  hintText: 'enter your bio',
                  textInputType: TextInputType.multiline,
                ),
                SizedBox(height: 24),
                InkWell(
                  onTap: () {
                    
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(color: Colors.blue),
                    child: Center(
                      child: Text(
                        'Sign Up',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height*0.17),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Already have an account? '),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        'Login',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
