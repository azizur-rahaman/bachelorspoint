import 'package:cloud_firestore/cloud_firestore.dart';

class PersonalInfoModel{
  num? meal;
  num? deposit;
  Timestamp? lastMealAddDate;
  Timestamp? lastDepositDate;
  

  PersonalInfoModel({this.meal, this.deposit, this.lastMealAddDate, this.lastDepositDate});

  static PersonalInfoModel fromJson(DocumentSnapshot docSnap){
    return PersonalInfoModel(
      meal: docSnap['meal'],
      deposit: docSnap['deposit'],
      lastMealAddDate: docSnap['lastMealAddDate'],
      lastDepositDate: docSnap['lastDepositDate']
    );
  }

  Map<String,dynamic> toJson(){
    return {
      'meal' : meal,
      'deposit' : deposit,
      'lastMealAddDate' : lastMealAddDate,
      'lastDepositDate' : lastDepositDate      
    };
  }
}