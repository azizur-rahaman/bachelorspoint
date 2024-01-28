import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/porviders/mess_provider.dart';
import 'package:bachelorspoint/resources/firestore_methods.dart';
import 'package:bachelorspoint/screens/create_mess_view.dart';
import 'package:bachelorspoint/widgets/build_primary_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

const PROFILE_CIRCLE_AVATAR = "https://yt3.googleusercontent.com/ytc/AIf8zZScUXLv7bt13CTq64XgWmqc5Zr6wfj9bhRiaypLbg=s900-c-k-c0x00ffffff-no-rj";
class NoMessFoundWidget extends StatefulWidget {
  NoMessFoundWidget({super.key});

  @override
  State<NoMessFoundWidget> createState() => _NoMessFoundWidgetState();
}

class _NoMessFoundWidgetState extends State<NoMessFoundWidget> {

  final _formkey = GlobalKey();
  final _messidController = TextEditingController();
  final _passowrdController = TextEditingController();

  bool dontPassword = true;
  bool startLoading = false;


  updateStartLoading(bool isLoading){
    setState(() {
      startLoading = isLoading;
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
    return Scaffold(body: _buildJoinAMessWithId(context: context));
  }

  _buildJoinAMessWithId({required context}){
    return Container(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 30.h),
            Center(child: SizedBox(
              height: 50.h,
              width: 50.h,
              child: CircleAvatar(
                backgroundImage: NetworkImage(PROFILE_CIRCLE_AVATAR),
              ),
            )),
        
            SizedBox(height: 10.h),
            Text("Join a mess with an ID", style: textThemeCustom.labelLarge,),
            _buildForm(key: _formkey, context: context),
          ],
        ),
      ),
    );
  }

  _buildForm({key, required BuildContext context}){
    return Padding(

      padding: EdgeInsets.all(50.w),
      child: Form(child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Mess ID", style: textThemeCustom.bodyMedium),
          SizedBox(height: 10.h),
          _buildTextFormField(controller: _messidController, labelText: "Mess ID", prefixIcon: FontAwesomeIcons.burger),
          SizedBox(height: 20.h),
          Text("Passcode", style: textThemeCustom.bodyMedium),
          SizedBox(height: 10.h),
          _buildTextFormField(controller: _passowrdController, labelText: "Password", prefixIcon: Icons.password),
          SizedBox(height: 40.h),
          
          InkWell(
            onTap: () async{

              MessProvider _messProvider = Provider.of<MessProvider>(context, listen: false);
              

              updateStartLoading(true);
              if(_messidController.text.isNotEmpty && _passowrdController.text.isNotEmpty){
                bool result = await FireStoreMethods().joinMess(messId: _messidController.text, password: _passowrdController.text);

                if(context.mounted && result){
                    _messProvider.refreshMessModel();
                }
              }else {
                Fluttertoast.showToast(msg: "Empty field found!");
              }
              updateStartLoading(false);
            },
            child: buildPrimaryButtonNoAnimation(title: "Join Mess", startLoading: startLoading, noPadding: true),
          ),
          SizedBox(height: 30.h),
          _makeOrSection(),
          SizedBox(height: 30.h),
          InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => CreateMessView()));
            },
          child: buildPrimaryButtonNoAnimation(title: "Create Mess", startLoading: false, noPadding: true),
          ),
          
        ],
      )),
    );
  }

  _buildTextFormField(
      {
        required TextEditingController controller,
        required String labelText,
        required IconData prefixIcon, IconData? suffixIcon,  Function()? func,
      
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
            color: ColorManager.primary.withOpacity(0.5))
        ),
    focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: 2,
            color: ColorManager.primary.withOpacity(0.5))
        ),
        error: null,
        errorMaxLines: 0,
      errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: 2,
            color: ColorManager.errorColor.withOpacity(0.5))
        ),
        prefixIcon: Icon(prefixIcon, color: Colors.black.withOpacity(0.5),),
        suffixIcon: suffixIcon != null
            ? InkWell(onTap: func, child: Icon(suffixIcon))
            : const SizedBox(),
      ),
    );
  }

  _makeOrSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,      children: [
        Container(
            height: 2.h, width: 100.w, color: Colors.grey.withOpacity(0.4)),
        SizedBox(width: 10.w),
        Text("or",
            style: TextStyle(
                fontSize: 18.sp, color: Colors.grey.withOpacity(0.9))),
        SizedBox(width: 10.w),
        Container(
            height: 2.h, width: 100.w, color: Colors.grey.withOpacity(0.4)),
      ],
    );
  }
}