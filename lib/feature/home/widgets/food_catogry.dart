import 'package:hungry_app/core/constant/app_colors.dart';
import 'package:hungry_app/shared/custom_text.dart';
import 'package:material_ui/material_ui.dart';

class FoodCatogry extends StatefulWidget {
 const FoodCatogry({super.key, required this.categories, required this.selectedIndex});
 final int selectedIndex;
final List categories ;
  @override
  State<FoodCatogry> createState() => _FoodCatogryState();
}

class _FoodCatogryState extends State<FoodCatogry> {
  late int selectedIndex;

  @override
  initState() {
    super.initState();
    selectedIndex = widget.selectedIndex;
  }

  
  @override
  Widget build(BuildContext context) {
    return 
              
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children:List.generate(widget.categories.length, (index){
                      return Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: selectedIndex == index? AppColors.primary:
                            AppColors.grey.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(15),
                          
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                              });
                            },
                            child: CustomText(
                              color:selectedIndex == index? AppColors.secondary: AppColors.black,
                              text: widget.categories[index],
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      );
                  }) ,
                ),
              );
  }
}