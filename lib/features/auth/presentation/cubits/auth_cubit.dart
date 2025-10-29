import 'package:app_3/features/auth/domain/model/app_user.dart';
import 'package:app_3/features/auth/domain/repository/auth_repo.dart';
import 'package:app_3/features/auth/presentation/cubits/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState>{
  final AuthRepo authRepo;
  AppUser? _currentUser;

  AuthCubit({required this.authRepo, }) : super(AuthInitial());

  AppUser? get currentUser => _currentUser;

  void checkAuth() async {
    emit(AuthLoading());

    final AppUser? user = await authRepo.getCurrentUser();

    if(user != null){
      _currentUser = user;
      emit(Authenticated(user));
    } else{
      emit(UnAuthenticated());
    }
  }

  Future<void> login(String email, String password) async {
    try{
      emit(AuthLoading());
      final user = await authRepo.loginWithEmailPassword(email, password);
      if(user != null){
        _currentUser = user;
        emit(Authenticated(user));
      }else{
        emit(UnAuthenticated());
      }
    }catch(e){
      emit(AuthError(e.toString()));
      emit(UnAuthenticated());
    }
  }
  Future<void> register(String name,String email,String password) async{
    try{
      emit(AuthLoading());
      final user = await authRepo.registerWithEmailPassword( email, password);
      if(user != null){
        _currentUser = user;
        emit(Authenticated(user));
      }else{
        emit(UnAuthenticated());
      }
    }catch(e){
      emit(AuthError(e.toString()));
      emit(UnAuthenticated());
    }
  }
  Future<void> logout()async{
    emit(AuthLoading());
    await authRepo.logout();
    emit(UnAuthenticated());
  }
}