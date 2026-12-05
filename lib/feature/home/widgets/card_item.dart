import 'package:gap/gap.dart';
import 'package:hungry_app/core/constant/app_colors.dart';
import 'package:hungry_app/shared/custom_text.dart';
import 'package:material_ui/material_ui.dart';

class CardItem extends StatelessWidget {
  const CardItem({super.key,
   required this.image,
    required this.text,
  required this.dec,
   required this.rate});

final String image , text, dec , rate;

  

  @override
  Widget build(BuildContext context) {
    return Card(
              color: AppColors.secondary,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(image,width:180),
                    Gap(5),
                    CustomText(
                      fontSize: 18,
                      text: text,
                      fontWeight: FontWeight.bold,
                    ),
                     Gap(5),
                     CustomText(
                      fontSize: 18,
                      text: dec,
                    ),
                    Gap(5),
                    SizedBox(
                      width:180,
                      child: Row(
                        children: [
                          Icon(Icons.star, color: Colors.yellow,),
                          CustomText(
                            fontSize: 18,
                            text: ' $rate',
                          ),
                          Spacer(),
                          Icon(Icons.favorite, color: AppColors.primary,),
                        ],
                      ),
                    ),
                  ],
                ),
              )
            );
  }
}