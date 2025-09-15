import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gotogether/firebase_options.dart';
import 'MyApp.dart';
import 'package:get/get.dart';
import 'data/repositories/authentication.dart';

void main() async{


  await GetStorage.init();
  final WidgetsBinding wb=WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: wb);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)
  .then((FirebaseApp value)=>Get.put(AuthenticationRepository()));




  runApp(MyApp());
}

