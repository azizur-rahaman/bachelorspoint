import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/features/auth/presentation/providers/auth_provider.dart';
import 'package:bachelorspoint/features/mess/presentation/pages/add_data_page.dart';
import 'package:bachelorspoint/features/ai/presentation/pages/ai_page.dart';
import 'package:bachelorspoint/features/home/presentation/pages/dashboard_page.dart';
import 'package:bachelorspoint/features/profile/presentation/pages/profile_page.dart';
import 'package:bachelorspoint/features/social/presentation/pages/feed_page.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _page = 0;
  late PageController pageController;
  bool isDataLoading = true;

  @override
  void initState() {
    super.initState();
    loadInitialData();
    pageController = PageController(initialPage: 0);
  }

  Future<void> loadInitialData() async {
    // Initializing auth state check
    await context.read<AuthProvider>().checkAuth();
    if (mounted) {
      setState(() {
        isDataLoading = false;
      });
    }
  }

  void onPageChanged(int page) {
    setState(() {
      _page = page;
    });
  }

  void navigationTapped(int page) {
    pageController.jumpToPage(page);
  }

  @override
  void dispose() {
    super.dispose();
    pageController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      body: SafeArea(
        child: PageView(
          controller: pageController,
          onPageChanged: onPageChanged,
          physics: const NeverScrollableScrollPhysics(),
          children: const [
            DashboardPage(isDataLoading: false),
            FeedPage(),
            AddDataPage(),
            AiPage(),
            ProfilePage(),
          ],
        ),
      ),
      bottomNavigationBar: authProvider.user?.messId == null
          ? null
          : BottomNavigationBar(
              selectedItemColor: ColorManager.secondary,
              unselectedItemColor: Colors.black.withValues(alpha: 0.8),
              backgroundColor: ColorManager.primary,
              onTap: navigationTapped,
              currentIndex: _page,
              items: [
                BottomNavigationBarItem(
                  activeIcon: const Icon(Icons.dashboard),
                  icon: const Icon(Icons.dashboard_outlined),
                  label: _page == 0 ? 'Dashboard' : '',
                  backgroundColor: ColorManager.primary,
                ),
                BottomNavigationBarItem(
                    activeIcon: const Icon(Icons.feed),
                    icon: const Icon(Icons.feed_outlined),
                    label: _page == 1 ? 'Feed' : '',
                    backgroundColor: ColorManager.primary),
                BottomNavigationBarItem(
                    icon: const FaIcon(FontAwesomeIcons.plus),
                    label: _page == 2 ? 'Add' : '',
                    backgroundColor: ColorManager.primary),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.auto_awesome),
                  label: _page == 3 ? 'Ask AI' : '',
                  backgroundColor: ColorManager.primary,
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.person),
                  label: _page == 4 ? 'Profile' : '',
                  backgroundColor: ColorManager.primary,
                ),
              ],
            ),
    );
  }
}
