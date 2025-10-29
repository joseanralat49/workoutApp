import 'package:app_3/features/auth/domain/model/app_user.dart';

abstract class AuthRepo{
  Future<AppUser?>loginWithEmailPassword(String email,String password);
  Future<AppUser?>registerWithEmailPassword(String email, String password);
  Future<void>logout();
  Future<AppUser?>getCurrentUser();
}