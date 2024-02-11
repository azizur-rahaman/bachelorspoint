import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/porviders/mess_provider.dart';
import 'package:bachelorspoint/porviders/user_provider.dart';
import 'package:bachelorspoint/resources/auth_methods.dart';
import 'package:bachelorspoint/resources/init_data.dart';
import 'package:bachelorspoint/screens/add_data_view.dart';
import 'package:bachelorspoint/screens/ai_view.dart';
import 'package:bachelorspoint/screens/dash_board_view.dart';
import 'package:bachelorspoint/screens/profile_view.dart';
import 'package:bachelorspoint/screens/social_media/feed_view.dart';
import 'package:bachelorspoint/screens/social_media/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class HomeView extends StatefulWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _page = 0; //! for testing make _page = 0
  late PageController pageController; // for tabs animation
  UserProvider? userProvider;
  bool isDataLoading = true;

  @override
  void initState() {
    super.initState();
    loadInitialData();
    pageController = PageController(initialPage: 0); //! for Testing remove initialPage = 2

  }


  loadInitialData()async{
    await InitData.init(context: context);
    setState(() {
      isDataLoading = false;
    });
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
  void dispose() {
    super.dispose();
    pageController.dispose();
  }


  @override
  Widget build(BuildContext context) {

    UserProvider userProvider = context.watch<UserProvider>();

    return Scaffold(
      body: SafeArea(
        child: PageView(
          controller: pageController,
          onPageChanged: onPageChanged,
          physics: NeverScrollableScrollPhysics(),
          children: [
            DashboardView(isDataLoading: isDataLoading),
            FeedView(),
            AddDataView(),
            AiView(),
            ProfileView(),
          ],
        ),
      ),
      bottomNavigationBar: 
      
      userProvider.user.messId == null
      ? null
      : BottomNavigationBar(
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
              Icons.auto_awesome,
            ),
            label: 'Ask AI',
            backgroundColor: ColorManager.primary,
          ),
          
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person,
            ),
            label: 'Profile',
            backgroundColor: ColorManager.primary,
          ),
        ],
      ),
    );
  }
}
