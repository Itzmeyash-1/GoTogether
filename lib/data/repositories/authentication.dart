


import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:gotogether/GetTogether/screens/HomeScreen.dart';
import 'package:gotogether/GetTogether/screens/Navigator.dart';
import 'package:gotogether/features/signup/EmailVerify.dart';


import '../../features/login/loginpage.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../Controller/UserController.dart';


class AuthenticationRepository extends GetxController{
  static AuthenticationRepository get instance=>Get.find();

  final auth=FirebaseAuth.instance;


  @override
  void onReady() {
    FlutterNativeSplash.remove();
    ScreenDirect();
  }

  Future<void> ScreenDirect() async{
    try{
      if(FirebaseAuth.instance.currentUser!=null){
        if(FirebaseAuth.instance.currentUser!.emailVerified){
          final controller=Get.put(UserController());
          await controller.fetchUserDetails();
          Get.offAll(ScreenNavigator());
        }else{
          Get.to(EmailVerify());
        }

      }else{
        Get.offAll(Loginpage());
      }
    }catch(e){
      Get.snackbar(e.toString(), '');
      Get.offAll(Loginpage());
    }






  }

  //sign in

  Future<UserCredential> LogIn(String email,String pwd) async {
    try{
      final usercred=await auth.signInWithEmailAndPassword(email:email , password: pwd);
      return usercred;

    }catch(e){
      throw Exception(e);
    }

  }
  //sign out
  Future<void> signout() async{
    try{
      auth.signOut();
    }catch(e){
      throw Exception(e);
    }

  }
  //forgot password
  Future<void> forgotPwd(String email)async{
    try{
      await auth.sendPasswordResetEmail(email: email);
    }catch(e){
      throw Exception(e);
    }
  }



  //google sign in
  Future<UserCredential> signinwithgoogle() async{
    try{
      final  googleSignIn = GoogleSignIn.instance;
      await googleSignIn.initialize(serverClientId: "603545060697-n02oqjrvclkp4k5gep343m1l81rtq1tn.apps.googleusercontent.com");
      final GoogleSignInAccount? account= await googleSignIn.authenticate();
      final googleOauth=await account?.authentication;
      final credentials=GoogleAuthProvider.credential(idToken: googleOauth?.idToken);

      return await auth.signInWithCredential(credentials);


    }catch(e){
      throw Exception(e);
    }
  }




  //register with email and password

  Future<UserCredential> registerWithEmailAndPwd(String email,String pwd) async{
    try{
      final usercred=await auth.createUserWithEmailAndPassword(email:email , password: pwd);
      return usercred;

    }catch(e){
      throw Exception(e);
    }
  }

  //send email verification

  Future<void> sendVerificationMail() async{
    try{
      await auth.currentUser!.sendEmailVerification();
    }catch(e){
      throw Exception(e);
    }
  }


  //deleting user
  Future<void> deleteUser() async{
    try{
      await auth.currentUser?.delete();
    }catch(e){
      throw Exception(e);
    }
  }

  //rest password mail

  Future<void> sendResetMail(String email) async{
    try{
      auth.sendPasswordResetEmail(email: email);
    }catch(e){
      throw Exception(e);
    }
  }
}