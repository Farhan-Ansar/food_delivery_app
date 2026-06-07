import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../model/app_user_model.dart';
import '../service/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService;

  AuthController(this._authService);

  final Rxn<User> firebaseUser = Rxn<User>();
  final Rxn<AppUserModel> appUser = Rxn<AppUserModel>();
  final RxBool isAuthReady = false.obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  StreamSubscription<User?>? _authSubscription;

  @override
  void onInit() {
    super.onInit();

    _authSubscription = _authService.authStateChanges.listen((user) async {
      firebaseUser.value = user;

      if (user == null) {
        appUser.value = null;
        isAuthReady.value = true;
        return;
      }

      final profile = await _authService.getUserProfile(user.uid);
      appUser.value = profile ?? AppUserModel.fromFirebaseUser(user);
      isAuthReady.value = true;
    });
  }

  Future<void> signInWithGoogle() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      await _authService.signInWithGoogle();
    } on FirebaseAuthException catch (e) {
      errorMessage.value = _firebaseError(e.code);
      Get.snackbar('Login Failed', errorMessage.value);
    } catch (_) {
      errorMessage.value = 'Google login failed. Please try again.';
      Get.snackbar('Login Failed', errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    try {
      isLoading.value = true;
      await _authService.signOut();
    } catch (_) {
      Get.snackbar('Error', 'Logout failed. Please try again.');
    } finally {
      isLoading.value = false;
    }
  }

  String _firebaseError(String code) {
    switch (code) {
      case 'account-exists-with-different-credential':
        return 'This email is already linked with another login method.';
      case 'invalid-credential':
        return 'Invalid login credentials.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'network-request-failed':
        return 'Please check your internet connection.';
      default:
        return 'Something went wrong. Please try again.';
    }
  }

  @override
  void onClose() {
    _authSubscription?.cancel();
    super.onClose();
  }
}