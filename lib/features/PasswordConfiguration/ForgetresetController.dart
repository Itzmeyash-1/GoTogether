

import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:gotogether/features/PasswordConfiguration/resetPwd_mail.dart';

import '../../data/repositories/authentication.dart';
import '../../utils/NetworkManager.dart';
import '../../utils/PopUps/FullScreenLoaders.dart';
import '../../utils/PopUps/Loaders.dart';


class ForgotResetController extends GetxController{

  static ForgotResetController get instance=>Get.find();
  final remainingsecs=0.obs;
  Timer? timer;

  final email=TextEditingController();

  final formkey=GlobalKey<FormState>();

  sendforgotemail() async{
    try{
      FullScreenLoaders.openLoadingDailog("Sending Email...","assets/images/Loading.json");

      if(!formkey.currentState!.validate()){
        FullScreenLoaders.stopLoading();
        return;
      }
      final connection=await NetworkManager.instance.isconnected();
      if(!connection){
        Loaders.errorsnackbar(title: "No Internet connection");
        FullScreenLoaders.stopLoading();
        return;
      }

      await AuthenticationRepository.instance.sendResetMail(email.text.trim());
      Loaders.successsnackbar(title: "Email send",message: "Check your mail and reset tour password");
      FullScreenLoaders.stopLoading();

      Get.to(()=>ResetpwdMail());
      resendcalmdown();




    }on FirebaseAuthException catch (e) {
      FullScreenLoaders.stopLoading();
      if (e.code == 'user-not-found') {
        Loaders.errorsnackbar(title: 'Oh Snap!', message: 'No user account was found for this email.');
      } else {
        Loaders.errorsnackbar(title: 'Authentication Error', message: e.message ?? 'An unexpected error occurred.');
      }
    } catch (e) {
      FullScreenLoaders.stopLoading();
      Loaders.errorsnackbar(title: 'Oh Snap!', message: e.toString());
    }
  }

  void resendforgotemail() async{


    try{
      final connection=await NetworkManager.instance.isconnected();
      if(!connection){
        FullScreenLoaders.stopLoading();
        return;
      }

      await AuthenticationRepository.instance.sendResetMail(email.text.trim());

      Loaders.successsnackbar(title: "Email send",message: "Check your mail and reset tour password");
      resendcalmdown();



    }catch(e){
      Loaders.errorsnackbar(title: e.toString());
    }
  }

  void resendcalmdown(){
    remainingsecs.value=60;
    timer?.cancel();
    timer=Timer.periodic(Duration(seconds: 1), (timer){
      if(remainingsecs.value!=0) {
        remainingsecs.value--;
      }else{
        timer.cancel();
      }
    });

  }


}