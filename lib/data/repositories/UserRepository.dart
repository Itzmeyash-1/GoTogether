import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../utils/PopUps/Loaders.dart';
import '../UserModel/UserModel.dart';
import 'authentication.dart';
class userRepository extends GetxController{
  static userRepository get instance=>Get.find();
  final _db=FirebaseFirestore.instance;


  //saving user record to firestore
  Future<void> saveUserRecord(UserModel user) async{
    try{
      await _db.collection("Users").doc(user.id).set(user.tojson(user));
    }catch(e){
      throw Exception(e);
    }
  }


  //fetching user record from firestore
  Future<UserModel> fetchuserdetails() async{
    try{
      final currentuserid=FirebaseAuth.instance.currentUser?.uid;
      final data=await _db.collection('Users').doc(currentuserid).get();
      if(data.exists){
        return UserModel.fromSnapshot(data);
      }else{
      //  Loaders.warningSnackBar(title: "Sorryy!! no data found");
        return UserModel.empty();
      }

    }catch(e){
      throw Exception(e);
    }
  }

  //updating record to firestore

  Future<void> updateuserdetails(UserModel user) async{
    try{
      final data=await _db.collection("Users").doc(user.id).update(user.tojson(user));

    }catch(e){
      throw Exception(e);
    }
  }

  //updating singlefield to userdetails in firestore
  Future<void> updateSinglefield(Map<String,dynamic> fielddata) async{
    try{
      final data=await _db.collection("Users").doc(FirebaseAuth.instance.currentUser?.uid).update(fielddata);

    }catch(e){
      throw Exception(e);
    }
  }
  //deleting user from firestore
  Future<void> deleteUser(String Userid) async{
    try{
      final data=await _db.collection("Users").doc(Userid).delete();
      await AuthenticationRepository.instance.deleteUser();

    }catch(e){
      throw Exception(e);
    }
  }


}
