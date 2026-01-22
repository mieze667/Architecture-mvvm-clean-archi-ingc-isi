//sans utilisation de provider
import 'package:app_mvvm_ingc_isi/models/user_model.dart';
import 'package:app_mvvm_ingc_isi/repositories/user_repository.dart';

class UserViewModel {
  final UserRepository repository; //Polymorphisme

  UserViewModel(this.repository);

  // Declaration des variables d'etat qui gere l'affichage
  List<UserModel> utilisateurs = [];

  String? erreur;

  bool isLoading = false;

  Future<void> chargementUtilisateur() async {
    erreur = null;
    isLoading = true;
    try {
      utilisateurs = await repository.fetchAllUsers();
    } catch (e) {
      erreur = e.toString();
      isLoading =false; 
    }finally{
      isLoading = false;
    }

  } 
}