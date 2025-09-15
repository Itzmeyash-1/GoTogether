import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/UserModel/UserModel.dart';
import '../../data/repositories/UserRepository.dart';
import '../../data/repositories/authentication.dart';
import '../../utils/NetworkManager.dart';
import '../../utils/PopUps/FullScreenLoaders.dart';
import '../../utils/PopUps/Loaders.dart';
import 'EmailVerify.dart';


class SigninController extends GetxController {

  final pwdshow = false.obs;
  var dob = Rxn<DateTime>();
  final formkey = GlobalKey<FormState>();

  TextEditingController fname = TextEditingController();
  TextEditingController lname = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController gender = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController email = TextEditingController();


  pickdate(BuildContext context) async {
    final pickdate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      barrierColor: Colors.grey,
    );
    if (pickdate != null) {
      dob.value = pickdate;
    }
  }

  changeshow() {
    pwdshow.value = !pwdshow.value;
  }

  void signup() async {
    try {
      //loading
      FullScreenLoaders.openLoadingDailog(
        "Processing...",
        'assets/images/Loading.json',
      );
      //checking netowork connection
      final connection = await NetworkManager.instance.isconnected();
      if (!connection) {
        FullScreenLoaders.stopLoading();
        return;
      }
      if (!formkey.currentState!.validate()) {
        FullScreenLoaders.stopLoading();
        return;
      }
      final user = await AuthenticationRepository.instance
          .registerWithEmailAndPwd(email.text.trim(), password.text.trim());
      //model
      final newUser = UserModel(id: user.user!.uid,
          firstname: fname.text.trim(),
          lastname: lname.text.trim(),
          email: email.text.trim(),
          phone: phone.text.trim(),
          ProfilePricture: '',
          dob: dob.value.toString(), gender:gender.text);
      //store data

      final userrepository = Get.put(userRepository());
      await userrepository.saveUserRecord(newUser);

      Loaders.successsnackbar(title: "Congratulations",
          message: "You are successfully registered as New User");
      Get.offAll(EmailVerify());
    } catch (e) {
      FullScreenLoaders.stopLoading();
      Loaders.errorsnackbar(
          title: 'ohh! someting went wrong', message: e.toString());
    }
  }
}