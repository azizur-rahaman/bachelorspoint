// import 'package:bachelorspoint/config/color_manager.dart';
// import 'package:bachelorspoint/porviders/sign_up_provider.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class BuildTextFormFieldWidget extends StatelessWidget {
//   const BuildTextFormFieldWidget({super.key});
  
//   // get controller => null;

//   @override
//   Widget build(BuildContext context) {
//     return _buildTextFormField();
//   }



//   Widget _buildTextFormField(
//       {}) {
//     return SizedBox(
//       height: 55.h,
//       child: TextFormField(
      
//         controller: controller,
//         validator: (value) {
        
//           return null;
//         },
        
//         obscureText: labelText == "Password" || labelText == "Confirm Password"
//             ? watch.dontPassword
//             : false,
//         keyboardType: labelText == "Email"
//             ? TextInputType.emailAddress
//             : TextInputType.text,
//         decoration: InputDecoration(
//           labelText: labelText,
//         enabledBorder: OutlineInputBorder(
//             borderSide: BorderSide(
//               width: 2,
//               color: ColorManager.primary.withOpacity(0.5))
//           ),
//       focusedBorder: OutlineInputBorder(
//             borderSide: BorderSide(
//               width: 2,
//               color: ColorManager.primary.withOpacity(0.5))
//           ),
//           error: null,
//           errorMaxLines: 0,
//         errorBorder: OutlineInputBorder(
//             borderSide: BorderSide(
//               width: 2,
//               color: ColorManager.errorColor.withOpacity(0.5))
//           ),
//           prefixIcon: Icon(prefixIcon, color: Colors.black.withOpacity(0.5),),
//           suffixIcon: suffixIcon != null
//               ? InkWell(onTap: suffixIconFunc, child: Icon(suffixIcon))
//               : const SizedBox(),
//         ),
//       ),
//     );
//   }


// }