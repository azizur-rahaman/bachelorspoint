import 'package:cloud_firestore/cloud_firestore.dart';

class PersonalInfoModel{
  num? meal;
  num? deposit;
  Timestamp? lastMealAddDate;
  Timestamp? lastDepositDate;
  

  PersonalInfoModel({this.meal, this.deposit, this.lastMealAddDate, this.lastDepositDate});

  static PersonalInfoModel fromJson(DocumentSnapshot docSnap){

   bool mealFound = false;
   bool depositFound = false;
   bool mealDateFound = false;
   bool depositDateFound = false;
   
    
    if( (docSnap.data() as Map<String,dynamic>).containsKey("meal") ) {
      mealFound = true;
    }

    if( (docSnap.data() as Map<String,dynamic>).containsKey("deposit") ) {
      depositFound = true;
    }

    if( (docSnap.data() as Map<String,dynamic>).containsKey("lastMealAddDate") ) {
      mealDateFound = true;
    }

    if( (docSnap.data() as Map<String,dynamic>).containsKey("lastDepositDate") ) {
      depositDateFound = true;
    }

    return PersonalInfoModel(
      meal:  mealFound? docSnap['meal'] : 0,
      deposit: depositFound? docSnap['deposit'] : 0,
      lastMealAddDate: mealDateFound? docSnap['lastMealAddDate'] : Timestamp.now(),
      lastDepositDate: depositDateFound? docSnap['lastDepositDate'] : Timestamp.now(),
    );
  }

  Map<String,dynamic> toJson(){
    return {
      'meal' : meal??0,
      'deposit' : deposit??0,
      'lastMealAddDate' : lastMealAddDate,
      'lastDepositDate' : lastDepositDate
    };
  }
}