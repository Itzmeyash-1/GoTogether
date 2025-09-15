
import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel{
  final String id;
  final String firstname;
  String lastname;
  final String dob;
  final String email;
  final String phone;
  String ProfilePricture;
  final String gender;
  UserModel(
      {required this.id,
        required this.firstname,
        required this.lastname,
        required this.dob,
        required this.email,
        required this.phone,
        required this.ProfilePricture,required this.gender});

  String get fullname {
    return '$firstname $lastname';
  }

  static UserModel empty(){
    return UserModel(id: '', firstname: '', lastname: '', dob: '', email: '', phone: '', ProfilePricture: '',gender: '');
  }

  static List<String> nameParts(String? fullname){
    return fullname!.split(" ");
  }
  Map<String,dynamic> tojson(UserModel user){
    return {
      'FirstName':user.firstname,
      'LastName':user.lastname,
      'Username':user.dob,
      'Email':user.email,
      'Phone':user.phone,
      'gender':user.gender,
      'ProfilePicture':user.ProfilePricture
    };
  }

  factory UserModel.fromSnapshot(DocumentSnapshot<Map<String,dynamic>> document){

    if(document.data()!=null){
      final data=document.data();
      return UserModel(
          id: data?['uid'] ?? '',
          firstname: data?['FirstName'] ?? '',
          lastname: data?['LastName'] ?? '',
          email: data?['Email'] ?? '',
          phone: data?['Phone'] ?? '',
          ProfilePricture: data?['ProfilePicture'] ?? '',
          dob: data?["dob"] ?? '', gender: data?["gender"]??'');
    }else{
      return UserModel.empty();
    }

  }


}