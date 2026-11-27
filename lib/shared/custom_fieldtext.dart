import 'package:material_ui/material_ui.dart';
import 'package:hungry_app/core/constant/app_colors.dart';

class CustomFieldtext extends StatefulWidget {
  const CustomFieldtext({
    super.key,
    required this.hinttext,
    required this.controller, 
    required this.isPassword,
      
     });

 final String hinttext ;
final TextEditingController controller ;
final bool isPassword ;

  @override
  State<CustomFieldtext> createState() => _CustomFieldtextState();
}

class _CustomFieldtextState extends State<CustomFieldtext> {
late bool obscureText ;

 @override
  void initState() {
    obscureText =widget.isPassword;
    super.initState();
  }

  void togglePassword() {
    setState(() {
      obscureText = !obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return 
    TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please fill ${widget.hinttext}';
                    }
                    return null;
                  },
                  obscureText:obscureText,
                 controller: widget.controller,
                cursorColor: AppColors.primary,
                cursorHeight: 20,
                decoration: InputDecoration(
                    suffixIcon: widget.isPassword? GestureDetector(
                      child: Icon(Icons.remove_red_eye ),
                      onTap: () {
                        togglePassword();
                      },
                    ):null,
                  hintText: widget.hinttext,
                  filled: true,
                  
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: AppColors.secondary),
                  ),
                  
                  
                ),
                
               );
  }
}