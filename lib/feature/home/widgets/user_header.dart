import 'package:flutter_svg/svg.dart';
import 'package:hungry_app/core/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class UserHeader extends StatelessWidget {
  const UserHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [  
                   SvgPicture.asset('assets/logo/logo.svg',
                   height: 35,
                        colorFilter: ColorFilter.mode(AppColors.primary, BlendMode.srcIn)), 
                        CircleAvatar(
                          radius: 30,
                        ),
                        
                      ],       
                    );
  }
}