import 'package:flutter/material.dart';
import 'package:to_do_afternoon/constants/app_colors.dart';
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
  bool isLoading = false;

  void iconButtonFunction() {
    setState(() {
      isObscure = !isObscure;
    });
  }

  @override
  void initState() {
    emailFocus.addListener(() {
      setState(() {});
    });
    passFocus.addListener(() {
      setState(() {});
    });
    super.initState();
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

    return Scaffold(
      backgroundColor: AppColors.bgColor,
      resizeToAvoidBottomInset: false,
      body: SingleChildScrollView(
        physics: isKeyboardOpen ? BouncingScrollPhysics() : NeverScrollableScrollPhysics(),
        child: Container(
          constraints: BoxConstraints(minHeight: screenHeight),
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.topRight,
              radius: 1.3,
              colors: [
                AppColors.appbarColor.withValues(alpha: 0.35),
                AppColors.bgColor,
              ],
              stops: [0.0, 0.6],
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
                        Icon(
                          Icons.check_circle_outline,
                          color: AppColors.fabColor,
                          size: 44,
                          shadows: [
                            Shadow(
                              color: AppColors.fabColor,
                              blurRadius: 20,
                            ),
                          ],
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'DSTP-Todo',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryText,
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
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryText,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Sign in to continue your journey',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ),

                  const SizedBox(height: 60),

                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: emailFocus.hasFocus
                          ? [
                        BoxShadow(
                          color: AppColors.fabColor.withValues(alpha: 0.4),
                          blurRadius: 10,
                          spreadRadius: 1,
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
                      cursorColor: AppColors.fabColor,
                      style: const TextStyle(
                        color: AppColors.primaryText,
                        fontSize: 16,
                      ),
                      decoration: InputDecoration(
                        fillColor: AppColors.inputFieldBgColor,
                        filled: true,
                        hintText: "Email Address",
                        hintStyle: const TextStyle(
                          color: AppColors.secondaryText,
                          fontSize: 16,
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 18),
                        prefixIcon: const Icon(
                          Icons.email_outlined,
                          size: 22,
                          color: AppColors.secondaryText,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.fabColor,
                            width: 1.5,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.taskCardBorderColor,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: passFocus.hasFocus
                          ? [
                        BoxShadow(
                          color: AppColors.fabColor.withValues(alpha: 0.4),
                          blurRadius: 10,
                          spreadRadius: 1,
                        ),
                      ]
                          : null,
                    ),
                    child: TextField(
                      focusNode: passFocus,
                      controller: passController,
                      obscureText: isObscure,
                      textInputAction: TextInputAction.done,
                      cursorColor: AppColors.fabColor,
                      style: const TextStyle(
                        color: AppColors.primaryText,
                        fontSize: 16,
                      ),
                      decoration: InputDecoration(
                        fillColor: AppColors.inputFieldBgColor,
                        filled: true,
                        hintText: "Password",
                        hintStyle: const TextStyle(
                          color: AppColors.secondaryText,
                          fontSize: 16,
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 18),
                        prefixIcon: const Icon(
                          Icons.lock_outline,
                          size: 22,
                          color: AppColors.secondaryText,
                        ),
                        suffixIcon: IconButton(
                          onPressed: iconButtonFunction,
                          icon: Icon(
                            isObscure
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: AppColors.secondaryText,
                            size: 22,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.fabColor,
                            width: 1.5,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.taskCardBorderColor,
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
                          color: AppColors.fabColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: screenHeight * 0.08),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () async {
                        isLoading = true;
                        setState(() {});
                        await Future.delayed(Duration(seconds: 2));
                        if (!mounted) return;
                        isLoading = false;
                        setState(() {});

                        if (emailController.text.isEmpty || passController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: AppColors.cancelIconColor,
                              content: Text(
                                "Please enter email and password",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: AppColors.primaryText,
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
                        backgroundColor: AppColors.primaryBtnColor,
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
                              color: AppColors.primaryBtnTextColor,
                              strokeWidth: 2,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            "Signing in..",
                            style: TextStyle(
                              color: AppColors.primaryBtnTextColor,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      )
                          : const Text(
                        'LOGIN',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryBtnTextColor,
                          letterSpacing: 1,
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
                          color: AppColors.primaryText,
                          fontSize: 15,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: const Text(
                          'Sign Up',
                          style: TextStyle(
                            color: AppColors.fabColor,
                            fontSize: 15,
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