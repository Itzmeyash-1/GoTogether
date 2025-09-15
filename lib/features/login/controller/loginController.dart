import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../data/Controller/UserController.dart';
import '../../../data/repositories/authentication.dart';
import '../../../utils/NetworkManager.dart';
import '../../../utils/PopUps/FullScreenLoaders.dart';
import '../../../utils/PopUps/Loaders.dart';


class LoginConroller extends GetxController{
  static LoginConroller get instance=>Get.find();

  final formkey=GlobalKey<FormState>();
  final email=TextEditingController();
  final password=TextEditingController();
  final storage=GetStorage();

  final showpwd=false.obs;
  final checkboxval=false.obs;

  void changeshow(){
    showpwd.value=!showpwd.value;
  }
  Future<void> login() async{
    try{
      FullScreenLoaders.openLoadingDailog("Wait a moment!!", 'assets/images/Loading.json');

      //checking network connection

      final connection=await NetworkManager.instance.isconnected();
      if(!connection){
        FullScreenLoaders.stopLoading();
        Loaders.errorsnackbar(title: "Check Your INTERNET CONNECTION!");
        return;

      }
      if(!formkey.currentState!.validate()){
        FullScreenLoaders.stopLoading();
        return;
      }
      if(checkboxval.value){
        storage.write('rememberme_email', email.text.trim());
        storage.write('rememberme_pwd', password.text.trim());

      } else {
        storage.remove('rememberme_email');
        storage.remove('rememberme_pwd');
      }

      final usercredentials=await AuthenticationRepository.instance.LogIn(email.text.trim(), password.text.trim());

      FullScreenLoaders.stopLoading();
      AuthenticationRepository.instance.ScreenDirect();

    } on FirebaseAuthException catch (e) {

      FullScreenLoaders.stopLoading();
      if (e.code == 'invalid-credential' || e.code == 'user-not-found' || e.code == 'wrong-password') {

        Loaders.errorsnackbar(title: 'Login Failed', message: 'The email or password you entered is incorrect. Please try again.');

      } else {
        Loaders.errorsnackbar(title: 'Authentication Error', message: e.message ?? 'An unexpected error occurred.');
      }
    }catch(e){
      Loaders.errorsnackbar(title: e.toString());
      FullScreenLoaders.stopLoading();
    }
  }

  Future<void> googlelogin() async{
    try{
      FullScreenLoaders.openLoadingDailog("Wait a moment!!", 'assets/images/Loading.json');
      final connection=await NetworkManager.instance.isconnected();
      if(!connection){
        Loaders.warningSnackBar(title: "NO INTERNET CONNECTION");
        FullScreenLoaders.stopLoading();
        return;
      }
      final UserCredential usercredentials=await AuthenticationRepository.instance.signinwithgoogle();

      final controller=Get.put(UserController());

      await controller.saveuserRecord(usercredentials);

      FullScreenLoaders.stopLoading();
      AuthenticationRepository.instance.ScreenDirect();


    }catch(e){
      Loaders.errorsnackbar(title: e.toString());
      FullScreenLoaders.stopLoading();
    }



  }

  @override
  void onInit() {
    super.onInit();
    if(storage.hasData('rememberme_email')){
      email.text=storage.read('rememberme_email');
      password.text=storage.read('rememberme_pwd');
    }

    }




}