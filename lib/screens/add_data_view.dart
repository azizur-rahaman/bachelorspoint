import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/porviders/mess_provider.dart';
import 'package:bachelorspoint/porviders/user_provider.dart';
import 'package:bachelorspoint/resources/auth_methods.dart';
import 'package:bachelorspoint/resources/firestore_methods.dart';
import 'package:bachelorspoint/screens/home_view.dart';
import 'package:bachelorspoint/utils/constants.dart';
import 'package:bachelorspoint/widgets/submit_btn.dart';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

const String PERSON_IMAGE = DEFAULT_USER_AVATAR_NETWORK;

class AddDataView extends StatefulWidget {
  AddDataView({super.key});

  @override
  State<AddDataView> createState() => _AddDataViewState();
}

class _AddDataViewState extends State<AddDataView> {
  DateTime dateTimeNow = DateTime.now();
  List? dateTime = [DateTime.now()];

  int activeSection = 1; // [ 1 == add meal] // [ 2 == deposit ]
  double meal = 1;

  final _depositController = TextEditingController(text: "0.00");
  final _bazarController = TextEditingController(text: "0.00");

  bool startLoading = false;
  bool startLoadingBazar = false;

  updateActiveSection(int index){
    setState(() {
      activeSection = index;
    });
  }

  incrementMeal(){

    if(meal == 0.0 || meal == 0.5){
      setState(() {
        meal += 0.5;
      });
    }else {
      setState(() {
        meal++;
      });
    }

  }

  decrementMeal(){
      if(meal.toInt() == 1){
        setState(() {
          meal = 0.5;
        });
      }else if(meal==0.5){
        if(meal == 0.5){
            setState(() {
              meal = 0;
            });
        }} else if(meal > 0.0){
          setState(() {
            meal--;
          });
      }

  }

  updateStartLoading(){
    setState(() {
      startLoading = !startLoading;
    });
  }

  updateStartLoadingBazar(){
    setState(() {
      startLoadingBazar = !startLoadingBazar;
    });
  }


  @override
  void dispose() {
    super.dispose();
    _depositController.dispose();
    _bazarController.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final userProvider = context.watch<UserProvider>();
    final messProvider = context.watch<MessProvider>();
    
    return Scaffold(
      body: SafeArea(child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            children: [
              // _buildCalenderSection(),
              SizedBox(height: 20.h),

              // ! Check if this is manager account, if yes then show add bazar option
              messProvider.messModel.manager[0] == FirebaseAuth.instance.currentUser!.uid
              ? _buildAddBazarSection(controller: _bazarController) 
              : Container(),


              SizedBox(height: 20.h),
              _buildAddMealorDepositSection(activeSection: activeSection, controller: _depositController, messProvider: messProvider, userName: userProvider.user.name),
            ],
          ),
        ),

      )),
    );
  }

  _buildCalenderSection(){
    return Container(
      height: 300.h,
      width: double.maxFinite,
      padding: EdgeInsets.only(top: 15.h, bottom: 0),
      decoration: BoxDecoration(
        color: ColorManager.thirdColorDark,
        borderRadius: BorderRadius.circular(10.w)
      ),
      child: Column(
            children: [           
               CalendarDatePicker2(
                
                onValueChanged: (value) {
                  dateTime = value;
                  debugPrint("Day: " + (value[0] as DateTime).day.toString());
                },
                config: CalendarDatePicker2Config(
                  
                firstDate: DateTime(
                dateTimeNow.year, dateTimeNow.month - 1
              ), lastDate: DateTime(
                dateTimeNow.year, dateTimeNow.month+1, dateTimeNow.day),
                selectedDayTextStyle: const TextStyle(color: Colors.white)
              ),
              
              value: [],
              ),

            ],
          ),
    );
  }


// Meal Add or Deposit Section
  _buildAddBazarSection({required TextEditingController controller}){
    return Container(
       height: 230.h,
      width: double.maxFinite,
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: ColorManager.thirdColorDark,
        borderRadius: BorderRadius.circular(10.w)
      ),
      child: Column(
        children: [
            _buildActiveSection(title: "Add Bazar", index: 0, color: ColorManager.secondaryLight, width: double.maxFinite),
            SizedBox(height: 20.h),
      
      Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const Text("Deposit will be added to this person"),
          SizedBox(height: 20.h),
         
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

             Container(
              height: 40.h,
              width: 100.h,
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: ColorManager.primary,
                borderRadius: BorderRadius.circular(10.w)
              ),
              child: 
              Center(child: TextFormField(
                controller: controller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: InputBorder.none  
                ),
              )),
              //Center(child: Text("12", style: textThemeCustom.labelLarge?.copyWith(color: Colors.black),),),
            ),

           
          ],),

          SizedBox(height: 20.h),
          SubmitBtnWidget(color: Colors.black, onPressed: 
          startLoadingBazar? 
          (){} :
          () async{
              
              FocusScope.of(context).unfocus();
              updateStartLoadingBazar();             
                try{
                  bool result = await FireStoreMethods().addRequest(amount: num.parse(_bazarController.text), context: context, requestedTo: "bazar");
                
                      if(result && context.mounted){
                        setState(() {
                          _bazarController.text = "0.00";
                        });
                      }
                    
                }catch (error){
                      debugPrint("------------> Error Found from _buildDepositAddSection() -> SubmitBtnWidget: $error");
                }

              updateStartLoadingBazar();

          }, height: 40.h, width: double.maxFinite, startLoading: startLoadingBazar)

        ],
      ),
    )
      ])
    );
  }





// Meal Add or Deposit Section
  _buildAddMealorDepositSection({required MessProvider messProvider, required TextEditingController controller, required int activeSection, required String userName}){
    return Container(
       height: 290.h,
      width: double.maxFinite,
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: ColorManager.thirdColorDark,
        borderRadius: BorderRadius.circular(10.w)
      ),
      child: Column(
        children: [
            _buildTitleMealOrDepositSection(),
            SizedBox(height: 20.h),
            activeSection == 1
            ? _buildMealAddSection(messProvider: messProvider, userName: userName)
            : _buildDepositAddSection(controller: controller, userId: AuthMethods.uid, userName: userName),
        ],
      ),
    );
  }

  _buildTitleMealOrDepositSection(){
    return Container(
                  height: 50.h,
                  width: double.maxFinite,
                  padding: EdgeInsets.all(7.w),
                  
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 130, 187, 211),
                    borderRadius: BorderRadius.circular(10.w)
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [ 
                      _buildActiveSection(index: 1, title: "Add meals"),
                      SizedBox(width: 10.w),
                      _buildActiveSection(index: 2, title: "Add Deposit"),
                    ],
                  )
              );
  }

// Meal Add start
  _buildMealAddSection({required MessProvider messProvider, required String userName}){
    return _mealAddWidget(userId: AuthMethods.uid, userName: userName);
  }

_mealAddWidget({required String userId, required String userName}) {

          return Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Column(
            children: [
              const Text("Meal will be added to this person"),
              
              SizedBox(height: 20.h),
              _buildProfileImageAndNameTile(imageUrl: PERSON_IMAGE, name: userName),
              SizedBox(height: 20.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                _buildAddOrMinusBtn(onPressed: () {
                  decrementMeal();
                }, icon: FontAwesomeIcons.minus),

                Container(
                  height: 30.h,
                  width: 75.h,
                  decoration: BoxDecoration(
                    color: ColorManager.primary,
                    borderRadius: BorderRadius.circular(10.w)
                  ),
                  child: Center(child: Text(meal.toString(), style: textThemeCustom.labelLarge?.copyWith(color: Colors.black),),),
                ),

                _buildAddOrMinusBtn(
                  onPressed: () {  
                      incrementMeal();
                  }, 
                  icon: FontAwesomeIcons.plus),



              ],),

              SizedBox(height: 20.h),
              SubmitBtnWidget(color: Colors.black, onPressed: 
              startLoadingBazar? 
              (){} :
              () async{
                FocusScope.of(context).unfocus();

                updateStartLoading();
                  try{
                      bool result = await FireStoreMethods().addRequest(amount: meal, context: context, requestedTo: 'meal');
                      
                      if(result && context.mounted){
                        setState(() {
                        meal=0.0;
                      });
                      }

                      // if(result){
                      //   if(context.mounted){
                      //     Navigator.push(context, MaterialPageRoute(builder: (_) => HomeView()));
                      //   }
                      // }
                  
                  }catch (error){
                    debugPrint("------------> Error Found from _mealAddWidget -> SubmitBtnWidget: $error");
                  }
                updateStartLoading();

              }, height: 40.h, width: double.maxFinite, startLoading: startLoading)

            ],
          ),
        );

}

_buildAddOrMinusBtn({required IconData icon, required Function() onPressed}){
  return InkWell(
    onTap: onPressed,
    child: Container(
              height: 30.h,
              width: 75.h,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(10.w)
              ),
               child: Center(child: Icon(icon, color: Colors.white, size: 20))
           
            ),
  );
}


// Deposit Start
_buildDepositAddSection({required TextEditingController controller, required String userId, required String userName}){
    return Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Text("Deposit will be added to this person"),
              SizedBox(height: 20.h),
              _buildProfileImageAndNameTile(imageUrl: PERSON_IMAGE, name: userName),
              SizedBox(height: 10.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                Container(
                  height: 30.h,
                  width: 75.h,
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: ColorManager.primary,
                    borderRadius: BorderRadius.circular(10.w)
                  ),
                  child: 
                  Center(child: TextFormField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      border: InputBorder.none  
                    ),
                  )),
                  //Center(child: Text("12", style: textThemeCustom.labelLarge?.copyWith(color: Colors.black),),),
                ),          
              ],),

              SizedBox(height: 20.h),

              SubmitBtnWidget( //! add deposit
                color: Colors.black, onPressed: 
                startLoading?
                (){}
                :() async{
                  
                  FocusScope.of(context).unfocus();
                  updateStartLoading();

                    try{
                      debugPrint("From deposit: ");
                      bool result = await FireStoreMethods().addRequest(amount: num.parse(controller.text), context: context, requestedTo: 'deposit');

                      if(result && context.mounted){
                        setState(() {
                          controller.text = "0.00";
                        });
                      }
                    
                    }catch (error){
                      debugPrint("------------> Error Found from _buildDepositAddSection() -> SubmitBtnWidget: $error");
                    }

                  updateStartLoading();

              }, height: 40.h, width: double.maxFinite, startLoading: startLoading,)

            ],
          ),
        );
}

// Active section
  _buildActiveSection({required index, required String title, Color? color, double? width}){
      return InkWell(
                    onTap: () {
                      updateActiveSection(index);
                    },
                    child: AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    height: 40.h,
                    width: width ?? 130.w,
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                          color: color 
                          ?? (activeSection != index? null:ColorManager.secondary),
                          borderRadius: BorderRadius.circular(10.w),
                      
                    ),
                        
                    child: Center(child: Text(title, style: textThemeCustom.titleSmall),),
                  ),
      );
    }



//! Universal

  _buildProfileImageAndNameTile({required String imageUrl, required String name}){
    return Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: 50.h, 
                  width: 50.h, 
                child: CircleAvatar(backgroundImage: NetworkImage(imageUrl))),
                SizedBox(width: 10.w),
                Text(name, style: textThemeCustom.headlineSmall),
              ],
            );
  }
}  