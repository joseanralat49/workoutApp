import 'package:app_3/features/auth/domain/model/app_user.dart';
import 'package:app_3/features/auth/domain/repository/auth_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthRepo implements AuthRepo{
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  @override
  Future<AppUser?> getCurrentUser() async {
   final firebaseUser = firebaseAuth.currentUser;

   if(firebaseUser == null) return null;

   return AppUser(
       uid: firebaseUser.uid,
       email: firebaseUser.email!);
  }

  @override
  Future<AppUser?> loginWithEmailPassword(String email, String password) async {
    try{
      UserCredential userCredential = await firebaseAuth.signInWithEmailAndPassword(email: email, password: password);

      AppUser user = AppUser(
          uid: userCredential.user!.uid,
          email: email);

      return user;
    }catch(e){
      throw Exception(e);
    }
  }

  @override
  Future<void> logout() async {
    await firebaseAuth.signOut();
  }


  @override
  Future<AppUser?> registerWithEmailPassword(String email, String password) async {
    try{
    UserCredential userCredential = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password);
    AppUser user = AppUser(uid: userCredential.user!.uid, email: email);
    return user;}catch(e){
      throw Exception(e);
    }
  }

}