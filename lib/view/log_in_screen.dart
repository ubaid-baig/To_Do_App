import 'package:flutter/material.dart';
import 'package:to_do_afternoon/view/dashboard_screen.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  bool isObscure = true;
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  FocusNode emailFocus = FocusNode();
  FocusNode passFocus = FocusNode();
  bool isEmailTapped = false;
  bool isLoading = false;

  void ShadowedField(){
    setState(() {
      isEmailTapped = !isEmailTapped;
    });
  }

  void iconButtonFunction() {
    setState(() {
      isObscure = !isObscure;
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    passController.dispose();
    emailFocus.dispose();
    passFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height;
    var screenWidth = MediaQuery.of(context).size.width;
    double keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    bool isKeyboardOpen = keyboardHeight > 0;

    print("KEYBOARD HEIGHT ${MediaQuery.of(context).viewInsets.bottom}");
    print(screenHeight);
    print(screenWidth);
    print(emailFocus.hasFocus);
    print(passFocus.hasFocus);

    return Scaffold(
      backgroundColor: const Color(0xFF0F0E13),
      resizeToAvoidBottomInset: false,
      body: SingleChildScrollView(
        physics: isKeyboardOpen ? BouncingScrollPhysics() : NeverScrollableScrollPhysics(),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF1E1A29),
                Color(0xFF0F0E13),
                Color(0xFF0F0E13),
              ],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.05,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),

                  Padding(
                    padding: EdgeInsets.only(
                      top: screenHeight * 0.07,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.check_circle_outline,
                          color: Color(0xFFB19CD9),
                          size: 36,
                          shadows: [
                            BoxShadow(
                              color: Colors.white,
                              blurRadius: 50,
                              spreadRadius: 20,
                            ),
                          ],
                        ),

                        const SizedBox(width: 12),

                        const Text(
                          'DSTP-Todo',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 60),

                  const Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Welcome Back',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Sign in to continue your journey',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                      ),
                    ),
                  ),

                  const SizedBox(height: 80),

                  Container(
                    decoration: BoxDecoration(
                      boxShadow: emailFocus.hasFocus
                          ? [
                        const BoxShadow(
                          color: Colors.purple,
                          blurRadius: 6,
                          spreadRadius: 0.4,
                        ),
                      ]
                          : null,
                    ),
                    child: TextField(
                      textInputAction: TextInputAction.next,
                      focusNode: emailFocus,
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      obscureText: false,
                      style: const TextStyle(
                        color: Colors.amber,
                        fontSize: 15,
                      ),
                      decoration: const InputDecoration(

                        fillColor: Color(0xFF1E1A29),
                        filled: true,
                        hintText: "abc@email.com",
                        hintStyle: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                        labelText: "Enter your email",
                        prefixIcon: Icon(
                          Icons.email_outlined,
                          size: 20,
                          color: Colors.white,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.purple,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.white,
                          ),
                        ),
                        disabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30,),

                  Container(
                    decoration: BoxDecoration(
                      boxShadow: passFocus.hasFocus
                          ? [
                        const BoxShadow(
                          color: Colors.purple,
                          blurRadius: 6,
                          spreadRadius: 0.4,
                        ),
                      ]
                          : null,
                    ),
                    child: TextField(
                      focusNode: passFocus,
                      controller: passController,
                      obscureText: isObscure,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                      ),
                      decoration: InputDecoration(
                        fillColor: const Color(0xFF1E1A29),
                        filled: true,
                        hintText: "Enter your password",
                        prefixIcon: const Icon(
                          Icons.lock,
                          size: 20,
                          color: Colors.white,
                        ),
                        suffixIcon: IconButton(
                          onPressed: iconButtonFunction,
                          icon: Icon(
                            isObscure
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        focusedBorder: const OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.purple,
                          ),
                        ),
                        enabledBorder: const OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.white,
                          ),
                        ),
                        disabledBorder: const OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 5),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(
                          color: Color(0xFF9D7BE4),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF9C77E5),
                            Color(0xFF7251C3),
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.purple,
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: () async {
                          isLoading = true;
                          setState(() {});
                          await Future.delayed(Duration(seconds: 2));
                          isLoading = false;
                          setState(() {});

                          if (isLoading) return;

                          print(emailController.text);

                          if (emailController.text.isEmpty || passController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                backgroundColor: Colors.red,
                                content: Text(
                                  "Please enter email and password",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            );
                          } else {
                            emailController.clear();
                            passController.clear();
                            var myRoute = MaterialPageRoute(
                              builder: (context) {
                                return DashboardScreen();
                              },
                            );

                            Navigator.pushReplacement(context, myRoute);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: isLoading
                            ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              "Signing in..",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        )
                            : const Text(
                          'LOGIN',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't have an account? ",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: const Text(
                          'Sign Up',
                          style: TextStyle(
                            color: Color(0xFF9D7BE4),
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
