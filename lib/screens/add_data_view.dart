import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/porviders/mess_provider.dart';
import 'package:bachelorspoint/resources/firestore_methods.dart';
import 'package:bachelorspoint/widgets/submit_btn.dart';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

const String PERSON_IMAGE = "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?q=80&w=2940&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";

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
              _buildAddMealorDepositSection(activeSection: activeSection, controller: _depositController),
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
          SubmitBtnWidget(color: Colors.black, onPressed: () async{
              
              updateStartLoadingBazar();

                try{
                  await FireStoreMethods().addBazar(bazar: num.parse(_bazarController.text), context: context);
                }catch (error){
                  Fluttertoast.showToast(msg: "Error fund: $error");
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
  _buildAddMealorDepositSection({required TextEditingController controller, required int activeSection}){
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
            ? _buildMealAddSection()
            : _buildDepositAddSection(controller: controller),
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
                      _buildActiveSection(index: 1, title: "Add your meals"),
                      SizedBox(width: 10.w),
                      _buildActiveSection(index: 2, title: "Deposit"),
                    ],
                  )
              );
  }

// Meal Add start
  _buildMealAddSection(){
  return Container(
    
    padding: EdgeInsets.symmetric(horizontal: 10.w),
    child: Column(
      children: [
        const Text("Meal will be added to this person"),
        
        SizedBox(height: 20.h),
        _buildProfileImageAndNameTile(imageUrl: PERSON_IMAGE, name: "Azizur"),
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
        SubmitBtnWidget(color: Colors.black, onPressed: () async{

          updateStartLoading();
            try{
                await FireStoreMethods().addMeal(meal: meal, context: context);
            }catch (error){
              Fluttertoast.showToast(msg: "Error fund: $error");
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
_buildDepositAddSection({required TextEditingController controller}){
  return Container(
      
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const Text("Deposit will be added to this person"),
          SizedBox(height: 20.h),
          _buildProfileImageAndNameTile(imageUrl: PERSON_IMAGE, name: " Azizur Rahaman"),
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
          SubmitBtnWidget(color: Colors.black, onPressed: () async{
              
              updateStartLoading();

                try{
                  await FireStoreMethods().addDeposit(deposit: num.parse(controller.text), context: context);
                }catch (error){
                  Fluttertoast.showToast(msg: "Error fund: $error");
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
                          ?? (activeSection != index? ColorManager.secondary:null),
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