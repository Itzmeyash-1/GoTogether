
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:gotogether/features/login/loginpage.dart';

import '../../utils/NetworkManager.dart';
import '../../utils/PopUps/FullScreenLoaders.dart';
import '../../utils/PopUps/Loaders.dart';
import '../UserModel/UserModel.dart';
import '../repositories/UserRepository.dart';


class UserController extends GetxController{
  UserController get instance=>Get.find();

  Rx<UserModel> user=UserModel.empty().obs;
  final controller=Get.put(userRepository());
  final showloading=false.obs;


  @override
  void onInit() {
    super.onInit();
    fetchUserDetails();
  }

  Future<void> saveuserRecord(UserCredential? usercred) async {
    try{
      final nameparts=UserModel.nameParts(usercred?.user?.displayName);

      if(usercred!=null){
        final user=UserModel(
            id: usercred.user!.uid,
            firstname: nameparts[0],
            lastname:(nameparts.length>1)?nameparts.sublist(1,).join(' '):'' ,
            email: usercred!.user!.email ?? '',
            phone: usercred!.user!.phoneNumber ??'',
            ProfilePricture: usercred?.user?.photoURL??'',
            gender: "",
            dob:"");

        await userRepository().saveUserRecord(user);
      }

    }catch(e){
      Loaders.errorsnackbar(title: "Data Not saved",message: e.toString());
    }

  }

  //fetching data

  Future<void> fetchUserDetails() async{
    try{
      showloading.value=true;
      final data=await controller.fetchuserdetails();
      user.value=data;

    }catch(e){
      UserModel.empty();
      Loaders.errorsnackbar(title: e.toString());
    }finally{
      showloading.value=false;
    }
  }

  deleteUserAccount() async{
    try{
      FullScreenLoaders.openLoadingDailog("Deleting Account..", 'assets/images/Loading 40 _ Paperplane.json');
      final connection=await NetworkManager.instance.isconnected();
      if(!connection){
        Loaders.warningSnackBar(title: "NO INTERNET CONNECTION");
        FullScreenLoaders.stopLoading();
        return;
      }
      await controller.deleteUser(FirebaseAuth.instance.currentUser!.uid);
      FullScreenLoaders.stopLoading();
      user.value=UserModel.empty();
      Loaders.successsnackbar(title: "Account Deleted Successfully");
      Get.offAll(Loginpage());

    }catch(e){
      Loaders.errorsnackbar(title: e.toString());
      FullScreenLoaders.stopLoading();
    }
  }


}