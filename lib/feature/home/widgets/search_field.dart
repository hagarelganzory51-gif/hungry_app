import 'package:hungry_app/core/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return   Material(
                  elevation: 2,
                  borderRadius: BorderRadius.circular(15),
                  shadowColor: AppColors.grey.withValues(alpha: 0.7),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search.. ',
                      fillColor: AppColors.secondary,
                      filled: true,
                      prefixIcon: Icon(Icons.search,
                      color: AppColors.grey,),
                     focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide:BorderSide(
                        color: AppColors.secondary,
                        
                      ),
                     ),
                     enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide:BorderSide(
                        color: AppColors.secondary,
                        
                      ),
                     ),
                    ),
                  ),
                );
  }
}