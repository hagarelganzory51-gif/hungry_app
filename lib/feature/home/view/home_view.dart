import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry_app/core/constant/app_colors.dart';
import 'package:hungry_app/feature/home/widgets/card_item.dart';
import 'package:hungry_app/shared/custom_text.dart';
import 'package:material_ui/material_ui.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {

List<String> categories = [
 'All',
 'Combos',
 'Sliders',
 'Classic'
];
 int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                 Gap(40),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        //logo
                        SvgPicture.asset('assets/logo/logo.svg',
                        height: 35,
                        colorFilter: ColorFilter.mode(AppColors.primary, BlendMode.srcIn)),
                       // profile icon
                        
                        CircleAvatar(
                          radius: 30,
                        ),
                      ],       
                    ),
                    //text
                    Gap(5),
                 CustomText(
                  color: AppColors.grey,
                  text: 'Hello friends',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,),
                  ],
                ),
                  
                //search bar
                Gap(30),
                Material(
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
                ),
                //categories
              Gap(40),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children:List.generate(categories.length, (index){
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
                              text: categories[index],
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      );
                  }) ,
                ),
              ),
               Gap(40),
              //card items
               
               GridView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 5,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.7,
                ),
               
                itemBuilder:(context, index) 
                => CardItem(
                  image: 'assets/splash/splash.png',
                  text: 'Cheeseburger',
                  dec: 'Wendy\'s Burger',
                rate: '5.99',
                           ),
               itemCount: 6,
                           ),
              
            
              ],
            ),
          ),
        )
      ),
    );
  }
}