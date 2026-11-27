import 'package:material_ui/material_ui.dart';
import 'package:hungry_app/core/constant/app_colors.dart';
import 'package:hungry_app/shared/custom_text.dart';

class CustomAuthBtn extends StatelessWidget {
  const CustomAuthBtn({super.key,
   this.onTap,
   required this.text
   });
  final Function()? onTap;
  final String text ;
  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
                        onTap: onTap,
                        child: Container(
                          width: double.infinity,
                          height: 50,
                          decoration: BoxDecoration(
                            color: AppColors.secondary,
                            borderRadius: BorderRadius.circular(10)
                          ),
                          child: Center(
                            child: CustomText(
                              text: text,
                              fontSize: 17,
                              fontWeight: FontWeight.w400,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      );
  }
}