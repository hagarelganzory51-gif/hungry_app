import 'package:hungry_app/core/constant/app_colors.dart';
import 'package:hungry_app/feature/auth/views/profile_view.dart';
import 'package:hungry_app/feature/cart/view/cart_view.dart';
import 'package:hungry_app/feature/home/view/home_view.dart';
import 'package:hungry_app/feature/orderhistory/views/order_history.dart';
import 'package:material_ui/material_ui.dart';

class Root extends StatefulWidget {
  const Root({super.key});
  @override
  State<Root> createState() => _RootState();
}
class _RootState extends State<Root> {
 final PageController controller = PageController();
  int currentIndex = 0;
  late List<Widget> screens;

  @override
  void initState() {
    screens = [
      const HomeView(),
      const CartView(),
      const OrderHistoryView(),
      const ProfileView(),
    ];
     super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:PageView(
        controller:controller ,
         physics:  NeverScrollableScrollPhysics(),
        children: screens,
       
      ),
      bottomNavigationBar: BottomNavigationBar(
        elevation: 0,
         backgroundColor: AppColors.primary,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.lightGrey,
        unselectedItemColor:Colors.grey.shade500,
        
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.local_restaurant_rounded), label: 'Order History'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
          controller.jumpToPage(index);
        },
      )

    );
  }
}