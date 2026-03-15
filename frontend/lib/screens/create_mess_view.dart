import 'package:bachelorspoint/resources/firestore_methods.dart';
import 'package:flutter/material.dart';
import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/widgets/build_primary_btn.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

const profileCircleAvatar = "https://yt3.googleusercontent.com/ytc/AIf8zZScUXLv7bt13CTq64XgWmqc5Zr6wfj9bhRiaypLbg=s900-c-k-c0x00ffffff-no-rj";
const sloganTitle = "Create a mess and be a Boss";

class CreateMessView extends StatefulWidget {
  const CreateMessView({super.key});

  @override
  State<CreateMessView> createState() => _CreateMessViewState();
}

class _CreateMessViewState extends State<CreateMessView> {

  final _formkey = GlobalKey();

  final _nameController = TextEditingController();
  final _messidController = TextEditingController();
  final _passowrdController = TextEditingController();
  bool dontPassword = true;
  bool startLoading = false;
  
  
  void updateLoading(){
    setState(() {
      startLoading = !startLoading;
    });
  }
  
  @override
  void dispose() {
    super.dispose();
    _messidController.dispose();
    _passowrdController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: _buildJoinAMessWithId()));
  }

  Widget _buildJoinAMessWithId(){
    return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: SizedBox(
            height: 50.h,
            width: 50.h,
            child: CircleAvatar(
              backgroundImage: NetworkImage(profileCircleAvatar),
            ),
          )),

          SizedBox(height: 10.h),
          Text(sloganTitle, style: textThemeCustom.labelLarge,),
          _buildForm(),
        ],
      );
  }

  Padding _buildForm(){
    return Padding(
      padding: EdgeInsets.all(50.w),
      child: Form(
        key: _formkey,
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text("Mess Name", style: textThemeCustom.bodyMedium),
          SizedBox(height: 15.h),
          _buildTextFormField(controller: _nameController, labelText: "Mess Name", prefixIcon: Icons.abc),
          SizedBox(height: 15.h),

          Text("Mess ID", style: textThemeCustom.bodyMedium),
          SizedBox(height: 15.h),
          _buildTextFormField(controller: _messidController, labelText: "Mess ID", prefixIcon: FontAwesomeIcons.burger),
          SizedBox(height: 15.h),

          Text("Passcode", style: textThemeCustom.bodyMedium),
          SizedBox(height: 15.h),
          _buildTextFormField(controller: _passowrdController, labelText: "Password", prefixIcon: Icons.password),
          SizedBox(height: 40.h),
          
          InkWell(
            onTap: 
            startLoading
            ?(){}
            :() async{
              
              FocusScope.of(context).unfocus();
              updateLoading();

              if(_nameController.text.isNotEmpty && _messidController.text.isNotEmpty && _passowrdController.text.isNotEmpty){
                  await FireStoreMethods().createMess(name: _nameController.text, messId: _messidController.text, password: _passowrdController.text, context: context);
                updateLoading();
              }else {
                Fluttertoast.showToast(msg: "Empty field found!");
                updateLoading();
              }
            },
            child: buildPrimaryButtonNoAnimation(title: "Create Mess", startLoading: startLoading, noPadding: true),
          ),
          SizedBox(height: 30.h),
          
        ],
      )),
    );
  }

Widget _buildTextFormField(
      {
        required TextEditingController controller,
        required String labelText,
        required dynamic prefixIcon, dynamic suffixIcon,  Function()? func,
      
      }) {
    return TextFormField(
    
      controller: controller,
      validator: (value) {
      
        return null;
      },
      
      obscureText: labelText == "Password" || labelText == "Confirm Password"
          ? dontPassword
          : false,
      keyboardType: labelText == "Email"
          ? TextInputType.emailAddress
          : TextInputType.text,
      decoration: InputDecoration(
        labelText: labelText,
      enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: 2,
            color: ColorManager.primary.withValues(alpha: 0.5))
        ),
    focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: 2,
            color: ColorManager.primary.withValues(alpha: 0.5))
        ),
        error: null,
        errorMaxLines: 0,
      errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: 2,
            color: ColorManager.errorColor.withValues(alpha: 0.5))
        ),
        prefixIcon: prefixIcon is IconData 
            ? Icon(prefixIcon, color: Colors.black.withValues(alpha: 0.5)) 
            : FaIcon(prefixIcon, color: Colors.black.withValues(alpha: 0.5)),
        suffixIcon: suffixIcon != null
            ? InkWell(onTap: func, child: suffixIcon is IconData ? Icon(suffixIcon) : FaIcon(suffixIcon))
            : const SizedBox(),
      ),
    );
  }


}