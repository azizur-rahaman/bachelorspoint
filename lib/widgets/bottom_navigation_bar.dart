import 'package:bachelorspoint/config/color_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class BottomNavigationBarCustom extends StatelessWidget {
    BottomNavigationBarCustom({super.key, required this.page, required this.navigationTapped});

  int page;
  Function() navigationTapped;


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.maxFinite,
      child: BottomNavigationBar(
          backgroundColor: ColorManager.primary,
          onTap: navigationTapped(),
          currentIndex: page,
          selectedItemColor: ColorManager.secondary.withOpacity(0.8),
          
          unselectedItemColor: Colors.black,
          // selectedIconTheme: IconThemeData(shadows: [BoxShadow(color: Colors.red)]),
          items: [
            
            BottomNavigationBarItem(
              tooltip: "Hi",
              activeIcon: Icon(Icons.dashboard),
              
              icon: Icon(Icons.dashboard_outlined),
              label: page == 0? 'Dashboard' : '',
              backgroundColor: ColorManager.primary,
            ),
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.search,
                  
                ),
               label: '',
                backgroundColor: ColorManager.primary),
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.add_circle,
                 
                ),
                label: '',
                backgroundColor: ColorManager.primary
                
                ),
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