
import 'package:gap/gap.dart';
import 'package:hungry_app/core/constant/app_colors.dart';
import 'package:hungry_app/feature/home/widgets/card_item.dart';
import 'package:hungry_app/feature/home/widgets/food_catogry.dart';
import 'package:hungry_app/feature/home/widgets/search_field.dart';
import 'package:hungry_app/feature/home/widgets/user_header.dart';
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
    'Classic',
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
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Gap(40),
              UserHeader(),
              Gap(5),
              CustomText(
                color: AppColors.grey,
                text: 'Hello friends',
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),

              Gap(30),
              SearchField(),
            Gap(30),

              Expanded(
                child: ScrollConfiguration(
                  behavior: const ScrollBehavior().copyWith(
                     scrollbars: false,
                       ),
                  child: CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: FoodCatogry(
                          selectedIndex: selectedIndex,
                          categories: categories,
                        ),
                      ),
                  
                      SliverPadding(
                        padding: const EdgeInsets.only(top: 20),
                        sliver: SliverGrid(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              return CardItem(
                                image: "assets/splash/splash.png",
                                text: "Cheese Burger",
                                dec: "Delicious cheese burger",
                                rate: "4.5",
                              );
                            },
                            childCount: 6,
                          ),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            childAspectRatio: 0.66,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
