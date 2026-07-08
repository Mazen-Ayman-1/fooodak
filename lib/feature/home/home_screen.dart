import 'package:flutter/material.dart';
import 'package:fooodak/cores/style/colors.dart';
import 'package:fooodak/cores/style/text_style.dart';
import 'package:fooodak/cores/widget/foood_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBody: true, // للسماح للمحتوى بالظهور خلف الـ Nav Bar الشفاف
      bottomNavigationBar: BottomNavigationBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        currentIndex: _currentNavIndex,
        onTap: (index) {
          setState(() {
            _currentNavIndex = index;
          });
        },
        selectedItemColor: ColorsApp.mainColor,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            activeIcon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Account',
          ),
        ],
      ),
      body: SafeArea(
        child: _currentNavIndex == 0
            ? SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.wb_sunny_rounded, color: Colors.orange),
                          const SizedBox(width: 8),
                          const Text("Good Morning", style: AppTextStyles.font16MediumBlack),
                          const Spacer(),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black),
                          ),
                        ],
                      ),
                      const SizedBox(height: 25),
                      const Text(
                        'Popular Food',
                        style: AppTextStyles.font18BoldButtonColor,
                      ),
                      const SizedBox(height: 15),
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        crossAxisSpacing: 15,
                        mainAxisSpacing: 15,
                        childAspectRatio: 0.75,
                        children: const [
                          FooodCard(
                            title: 'Fruit Salad',
                            image: 'assets/Image 1.png',
                            kcal: '120 Kcal',
                            time: '15 min',
                          ),
                          FooodCard(
                            title: 'Salmon Steak',
                            image: 'assets/monika-grabkowska-P1aohbiT-EY-unsplash 1.png',
                            kcal: '250 Kcal',
                            time: '25 min',
                          ),
                          FooodCard(
                            title: 'Beef Burger',
                            image: 'assets/pexels-william-choquette-2641886 1.png',
                            kcal: '450 Kcal',
                            time: '20 min',
                          ),
                          FooodCard(
                            title: 'Healthy Pasta',
                            image: 'assets/Image 1.png',
                            kcal: '300 Kcal',
                            time: '30 min',
                          ),
                          FooodCard(
                            title: 'Chicken Avocado',
                            image: 'assets/monika-grabkowska-P1aohbiT-EY-unsplash 1.png',
                            kcal: '350 Kcal',
                            time: '20 min',
                          ),
                          FooodCard(
                            title: 'Grilled Salmon',
                            image: 'assets/pexels-william-choquette-2641886 1.png',
                            kcal: '220 Kcal',
                            time: '25 min',
                          ),
                          FooodCard(
                            title: 'Veggie Burger',
                            image: 'assets/Image 1.png',
                            kcal: '400 Kcal',
                            time: '15 min',
                          ),
                          FooodCard(
                            title: 'Pasta Carbonara',
                            image: 'assets/monika-grabkowska-P1aohbiT-EY-unsplash 1.png',
                            kcal: '500 Kcal',
                            time: '35 min',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              )
            : Center(
                child: Text(
                  _currentNavIndex == 1 ? 'Favorite Screen' : 'Account Screen',
                  style: AppTextStyles.font18BoldButtonColor,
                ),
              ),
      ),
    );
  }
}
