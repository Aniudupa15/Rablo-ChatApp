import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  static AuthController get to => Get.find();
  FirebaseAuth _auth = FirebaseAuth.instance;
  FirebaseFirestore _firestore = FirebaseFirestore.instance;
  var isLoading = false.obs;

  User? get user => _auth.currentUser;

  Future<void> signUp(String name, String email, String mobile, String password) async {
    isLoading.value = true;
    try {
      UserCredential userCred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      await _firestore.collection('users').doc(userCred.user!.uid).set({
        'name': name,
        'email': email,
        'mobile': mobile,
        'uid': userCred.user!.uid,
      });
      Get.offAllNamed('/home');
    } catch (e) {
      Get.snackbar('Signup Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      Get.offAllNamed('/home');
    } catch (e) {
      Get.snackbar('Login Failed', e.toString());
    }
  }

  void signOut() async {
    await _auth.signOut();
    Get.offAllNamed('/login');
  }
}