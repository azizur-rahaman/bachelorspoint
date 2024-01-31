import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/porviders/user_provider.dart';
import 'package:bachelorspoint/screens/add_data_view.dart';
import 'package:bachelorspoint/screens/dash_board_view.dart';
import 'package:bachelorspoint/screens/profile_view.dart';
import 'package:bachelorspoint/screens/social_media/feed_view.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeView extends StatefulWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _page = 0; //! for testing make _page = 0
  late PageController pageController; // for tabs animation
  UserProvider? userProvider;
  @override
  void initState() {
    super.initState();
    pageController = PageController(initialPage: 0); //! for Testing remove initialPage = 2

  }


  @override
  void dispose() {
    super.dispose();
    pageController.dispose();
  }

  void onPageChanged(int page) {
    setState(() {
      _page = page;
    });
  }

  void navigationTapped(int page) {
    //Animating Page
    pageController.jumpToPage(page);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: PageView(
          controller: pageController,
          onPageChanged: onPageChanged,
          physics: NeverScrollableScrollPhysics(),
          children: [
            DashboardView(),
            FeedView(),
            AddDataView(),
            ProfileView(),
            ProfileView(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: ColorManager.secondary,
        unselectedItemColor: Colors.black.withOpacity(0.8),
        backgroundColor: ColorManager.primary,
        onTap: navigationTapped,
        currentIndex: _page,
        items: [
          BottomNavigationBarItem(
            activeIcon: Icon(Icons.dashboard),
            icon: Icon(Icons.dashboard_outlined),
            label: _page == 0 ? 'Dashboard' : '',
            backgroundColor: ColorManager.primary,
          ),
          BottomNavigationBarItem(
              activeIcon: Icon(Icons.feed),
              icon: Icon(
                Icons.feed_outlined,
              ),
              label: _page == 1 ? 'Feed' : '',
              backgroundColor: ColorManager.primary),
          BottomNavigationBarItem(
              icon: Icon(FontAwesomeIcons.plus),
              label: 'Add',
              backgroundColor: ColorManager.primary),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.favorite,
            ),
            label: '',
            backgroundColor: ColorManager.primary,
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person,
            ),
            label: '',
            backgroundColor: ColorManager.primary,
          ),
        ],
      ),
    );
  }
}
