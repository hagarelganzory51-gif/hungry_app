import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry_app/core/constant/app_colors.dart';
import 'package:hungry_app/feature/auth/widgets/custom_botom.dart';
import 'package:hungry_app/shared/custom_fieldtext.dart';

class SignupView extends StatelessWidget {
   SignupView({super.key});
  final TextEditingController emailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body:Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Form(
            key: formKey,
            child: Column(
              children: [
                Gap(100),
                        SvgPicture.asset(
                          'assets/logo/logo.svg'
                        ),
                        Gap(70),
                        CustomFieldtext(
                      isPassword: false,
                      hinttext: 'Email',
                      controller: emailController),
                       Gap(20),
                      CustomFieldtext(
                      isPassword: false,
                      hinttext: 'name',
                      controller: nameController),
                       Gap(20),
                      CustomFieldtext(
                      isPassword: true,
                      hinttext: 'password',
                      controller: passwordController),
                       Gap(20),
                      CustomFieldtext(
                      isPassword: true,
                      hinttext: 'Confirm Password',
                      controller: confirmPasswordController),
                       Gap(40),
                        CustomAuthBtn(
                          onTap: () {
                            if (formKey.currentState!.validate()) {
                            }
                          },
                          text: 'Sign Up',
                        ),
                        
            
              ],
            ),
          ),
        ),
      )
    );
  }
}