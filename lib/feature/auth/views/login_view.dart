import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry_app/core/constant/app_colors.dart';
import 'package:hungry_app/feature/auth/widgets/custom_botom.dart';
import 'package:hungry_app/shared/custom_fieldtext.dart';
import 'package:hungry_app/shared/custom_text.dart';

class LoginView extends StatelessWidget {
   LoginView({super.key});
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () { 
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
       
        backgroundColor: AppColors.primary,
        body:Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Gap(100),
                  SvgPicture.asset(
                    'assets/logo/logo.svg'
                  ),
                  Gap(20),
                  
                  CustomText(
                    text: 'Welcome to Hungry App',
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                    color: AppColors.secondary,
                  ),
                   Gap(40),
                  CustomFieldtext(
                    isPassword: false,
                    hinttext: 'Email',
                    controller: emailController),
                  Gap(20),
                   CustomFieldtext(
                    isPassword: true,
                    hinttext: 'Password',
                    controller:passwordController),
                   
                    Gap(40),
                    CustomAuthBtn(
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                        }
                      },
                      text: 'Login',
                    ),
                      
              
                  
                ],
              ),
            ),
          ),
        )
      ),
    );
  }
}