import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/models/notification_model.dart';
import 'package:bachelorspoint/resources/auth_methods.dart';
import 'package:bachelorspoint/resources/firestore_methods.dart';
import 'package:bachelorspoint/utils/constants.dart';
import 'package:bachelorspoint/widgets/place_holder_widgets.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class NotificationView extends StatefulWidget {
  const NotificationView({super.key, required this.messId, required this.adminUserId});

  final String messId;
  final String adminUserId;

  @override
  State<NotificationView> createState() => _NotificationViewState();
}

class _NotificationViewState extends State<NotificationView> {
  bool isStartLoading = false;

  void updateIsStartLoading(){
    setState(() {
      isStartLoading = !isStartLoading;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: Column(
        children: [
          
          isStartLoading == true
          ? LinearProgressIndicator()
          : Container(),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: 
              widget.adminUserId != AuthMethods.uid
              ? Center(child: Text("Admin can see all of the request", 
              textAlign: TextAlign.center,
              style: textThemeCustom.bodyMedium?.copyWith()))
              :StreamBuilder(stream: FirebaseFirestore.instance.collection('messList').doc(widget.messId).collection("userRequest").snapshots(), builder: (_,snapshot){
                 
                if (snapshot.hasData) {
                    if(snapshot.connectionState == ConnectionState.active){
                        return _buildNotificationWidget(snapshot);
                    }
                    return const PlaceHolderWidget();
                }
                return Center(child: Text("No request found!", 
                        textAlign: TextAlign.center,
                        style: textThemeCustom.bodyMedium?.copyWith()));
            
              })
              
              ),
          ),
        ],
      )
    );
  }

  AppBar _buildAppBar(BuildContext context){
    return AppBar(
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: Icon(Icons.arrow_back_ios, size: 24.sp)),
      backgroundColor: ColorManager.thirdColor,
      title: Text("Notifications", style: textThemeCustom.bodySmall?.copyWith(fontWeight: FontWeight.bold, color: Colors.black)), 
    );
  }

  ListView _buildNotificationWidget(AsyncSnapshot<QuerySnapshot<Map<String, dynamic>>> snapshot){
    return ListView.builder(
      itemCount: snapshot.data!.docs.length,
      itemBuilder: (_,index){
        
        RequestNotificationModel model = RequestNotificationModel.fromSnap(snapshot.data!.docs[index]);      
        
        return Container(
          
          margin: EdgeInsets.only(bottom: 20.h),
          padding: EdgeInsets.all(15.w),
          decoration: BoxDecoration(
          
            color: Colors.white.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(10.w)
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              
            Row(children: [
                              model.photoUrl != null
                        ? CircleAvatar(backgroundImage: NetworkImage(model.photoUrl.toString()))
                        : CircleAvatar(backgroundImage: const AssetImage(defaultUserAvatar)),
                      
                        SizedBox(width: 10.w),
                      
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(model.userName, style: const TextStyle(color: Colors.black)),
                          RichText(text: TextSpan(
                          children: [
                            TextSpan(text: "wants add ", style: TextStyle(color: Colors.black, fontSize: 8.sp)),
                            TextSpan(text: model.requestedTo, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                            TextSpan(text: " : ", style: const TextStyle(color: Colors.black)),
                            TextSpan(text: "${model.amount}", style: const TextStyle(color: Colors.red)),
                        ]
                      ),
                              ),
                        ],
                      ),
              ]),
          
          
          
            Row(
              mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
              onPressed: isStartLoading? (){}
              : () async{ 
                  updateIsStartLoading();
          
                  if(model.requestedTo == "meal"){                   
                    await FireStoreMethods().addMeal(meal: model.amount, context: context, userId: model.userId, messId: model.messId, docId: snapshot.data!.docs[index].id); 
                  }else if(model.requestedTo == "deposit") {
                    await FireStoreMethods().addDeposit(deposit: model.amount, context: context, userId: model.userId, messId: model.messId, docId: snapshot.data!.docs[index].id);
                  }else {
                    await FireStoreMethods().addBazar(amount: model.amount, context: context, docId: snapshot.data!.docs[index].id);
                  }
                  
                  updateIsStartLoading();
              }, icon: Icon(Icons.check, size: 20.sp, color: Colors.green)),
              SizedBox(width: 5.w),
              IconButton(
                onPressed: isStartLoading? (){}
              : () async{ 
          
                    updateIsStartLoading();
                    await FireStoreMethods().deleteRequest(messId: model.messId, docId: snapshot.data!.docs[index].id);
                    updateIsStartLoading();
          
              },icon: FaIcon(FontAwesomeIcons.circleXmark, size: 20.sp, color: Colors.red)),
            ],
                  )
            ],
          ),
        );
        
    
      
      });
  }
}